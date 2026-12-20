# CredentialStore.ps1
# Windows の資格情報マネージャー（汎用資格情報）に APIキーを保存・確認・取得・削除する関数。
# 管理者の権限は要りません。保存先は、このPCの、いま使っている Windows ユーザーの中だけです。
#
# 使い方（Claude がコマンドの中で使う）:
#   . .\scripts\CredentialStore.ps1
#   $key = Get-ApiKey -Name REDMINE_API_KEY      # 値は変数に入れるだけ。画面に出さない

if (-not ('ClaudeHandsOn.CredStore' -as [type])) {
    Add-Type -TypeDefinition @'
using System;
using System.ComponentModel;
using System.Runtime.InteropServices;

namespace ClaudeHandsOn {
    public static class CredStore {
        [StructLayout(LayoutKind.Sequential, CharSet = CharSet.Unicode)]
        private struct CREDENTIAL {
            public int Flags;
            public int Type;
            public string TargetName;
            public string Comment;
            public long LastWritten;
            public int CredentialBlobSize;
            public IntPtr CredentialBlob;
            public int Persist;
            public int AttributeCount;
            public IntPtr Attributes;
            public string TargetAlias;
            public string UserName;
        }

        private const int CRED_TYPE_GENERIC = 1;
        private const int CRED_PERSIST_LOCAL_MACHINE = 2;
        private const int ERROR_NOT_FOUND = 1168;

        [DllImport("advapi32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
        private static extern bool CredWrite(ref CREDENTIAL credential, int flags);

        [DllImport("advapi32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
        private static extern bool CredRead(string target, int type, int flags, out IntPtr credential);

        [DllImport("advapi32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
        private static extern bool CredDelete(string target, int type, int flags);

        [DllImport("advapi32.dll")]
        private static extern void CredFree(IntPtr buffer);

        public static void Write(string target, string userName, string secret) {
            var c = new CREDENTIAL();
            c.Type = CRED_TYPE_GENERIC;
            c.TargetName = target;
            c.UserName = userName;
            c.Persist = CRED_PERSIST_LOCAL_MACHINE;
            c.CredentialBlobSize = secret.Length * 2;
            c.CredentialBlob = Marshal.StringToCoTaskMemUni(secret);
            try {
                if (!CredWrite(ref c, 0)) {
                    throw new Win32Exception(Marshal.GetLastWin32Error());
                }
            } finally {
                Marshal.ZeroFreeCoTaskMemUnicode(c.CredentialBlob);
            }
        }

        // 見つからなければ null を返す
        public static string Read(string target) {
            IntPtr p;
            if (!CredRead(target, CRED_TYPE_GENERIC, 0, out p)) {
                int err = Marshal.GetLastWin32Error();
                if (err == ERROR_NOT_FOUND) { return null; }
                throw new Win32Exception(err);
            }
            try {
                var c = (CREDENTIAL)Marshal.PtrToStructure(p, typeof(CREDENTIAL));
                if (c.CredentialBlobSize == 0) { return ""; }
                return Marshal.PtrToStringUni(c.CredentialBlob, c.CredentialBlobSize / 2);
            } finally {
                CredFree(p);
            }
        }

        // 削除したら true、もともと無ければ false
        public static bool Delete(string target) {
            if (CredDelete(target, CRED_TYPE_GENERIC, 0)) { return true; }
            int err = Marshal.GetLastWin32Error();
            if (err == ERROR_NOT_FOUND) { return false; }
            throw new Win32Exception(err);
        }
    }
}
'@
}

function Assert-ApiKeyName([string]$Name) {
    if ($Name -notmatch '^[A-Za-z0-9_.\-/]+$') {
        throw "名前に使えるのは半角の英数字と _ . - / だけです: $Name"
    }
}

function Get-ApiKey {
    # キーの値を返す。必ず変数に入れて使い、画面・ファイルに出さないこと。
    param([Parameter(Mandatory)][string]$Name)
    Assert-ApiKeyName $Name
    $value = [ClaudeHandsOn.CredStore]::Read($Name)
    if ($null -eq $value) { throw "資格情報マネージャーに $Name がありません。Save-ApiKey.ps1 で入れてください。" }
    if ($value.Length -eq 0) { throw "$Name は空で保存されています。Save-ApiKey.ps1 で入れ直してください。" }
    return $value
}

function Test-ApiKey {
    # 値は出さずに、あるかどうかと文字数だけを返す。
    param([Parameter(Mandatory)][string]$Name)
    Assert-ApiKeyName $Name
    $value = [ClaudeHandsOn.CredStore]::Read($Name)
    [pscustomobject]@{
        Name   = $Name
        Found  = ($null -ne $value)
        Length = if ($null -eq $value) { 0 } else { $value.Length }
    }
}
