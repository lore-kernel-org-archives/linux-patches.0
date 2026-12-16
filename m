Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436731;
	b=ON3tyksocLyZAGnmsehf9fm6ePpi12/1Prfx7mzfJC2t8nx9hW4a8P7FWHqLyNg6QvWX
	 0gn0DKMJlIUm4zC4QgWVstBA1jGnmVR7oduaJq3BDSq2U+UifnIgmpHIxkpu5Mzrs0h6g
	 d4WbeE5tO0sUu3U5pRXcxZS8YoTPkEX9NuterI828nEDq3eiYORmXeLpVAIfculJjPtEN
	 E5FOWyT/Mv4tdzde0Zgq/89SerJhypcUbCKteIZu3BFCz9qaz3R1btP041Gnujv9WZJ/N
	 2zNsDt61FNdcJM3uJE+1ItIh80CboM0lWMaV5rMJQhgjkUmlD+LXUr3qxk4R62q6YoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436731;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Avmm4UmJ7Y4F6KcMiVifHNaag5bPkm+yWrzeVYUFMws=;
	b=dm+OG3As6qiri0FSozRyirIBOFtfNeEGFy9uSUwUXABcfM3s6jNAh8bzzfS5f8gptznD
	 pyp8LJcX6plugQ3i7rS81yTo7u+lWPUATRaJlSo/hM/Dk7jk1uhWrXyFRfQ5R9hqEtNE/
	 IcJ191vHnGVaw0eIbWN+7Z7qsGZEpJidsGehgNFEdUhfOvYPoqj7nGcollZo78kjxvdbp
	 wIYhkjbasl54M/2I9UHZXLVKwSNYAMx+n/wvY5r8KghMjPBI8EyrsQ5aU7/TRsnp7C6v8
	 2zslndHa3cOw9Wxkvj8H3i4xz1ECN2NvshqOG3gVM18jokcA9HlQC4yLuYmU3oXWhXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IVyJxmXs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE58606A321;
	Wed, 16 Dec 2026 15:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IVyJxmXs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1202E1F00936;
	Wed, 16 Dec 2026 15:58:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436731;
	bh=Avmm4UmJ7Y4F6KcMiVifHNaag5bPkm+yWrzeVYUFMws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IVyJxmXsJ349YPs6mEsjoEwbAiDb+N+21HzTTLBJUBhEco2xFgvj07rspcFcwTgdg
	 VeNlnGu/4iSHb5qnpqMHXAQ+J2CrGBVTD9glvBszvIHMSfiHzzyehvoADPdM2eeDLU
	 AeOj3cRy7hFL4ZnFzc4bWu7677zrEsqymMzNaC4M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?J=C3=A9r=C3=A9my=20Jean?= <Jeremy.Jean@oss.cyber.gouv.fr>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 038/986] smb: client: validate absolute native symlink targets before NT fixups
Date: Wed, 16 Dec 2026 15:38:17 +0100
Message-ID: <20261216145330.456841360@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>

commit 23c240d9509e15f72e4112fc95f0160ab32ec430 upstream.

With symlinkroot unset, an absolute target is copied without conversion
to an NT drive path. Later code still assumes an NT prefix is present
when modifying the target and calculating the print name length.

For "/ab", this causes two failures: sym[5] and path[5] are written
past their allocations, and plen -= 2 * poff subtracts an assumed
8-byte prefix from a 6-byte UTF-16 target, wrapping u16 plen to 65534.
That underflow causes another overflow: memcpy() copies 65534 bytes
into a 24-byte buffer. A user with write access to a mounted share
can trigger these bugs with default settings.

Validate the NT drive prefix, including an ASCII drive letter, before
accessing fixed offsets or subtracting the prefix length.

Fixes: 3363da82e02f ("smb: client: fix native SMB symlink traversal")
Assisted-by: Codex:gpt-5
Signed-off-by: Jérémy Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
[ Backport: sbflags local does not exist in 6.18, use cifs_sb_flags(cifs_sb). ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/reparse.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/reparse.c b/fs/smb/client/reparse.c
index 47c8413d9ed9d..05b9e84b47230 100644
--- a/fs/smb/client/reparse.c
+++ b/fs/smb/client/reparse.c
@@ -3,6 +3,7 @@
  * Copyright (c) 2024 Paulo Alcantara <pc@manguebit.com>
  */
 
+#include <linux/ctype.h>
 #include <linux/fs.h>
 #include <linux/stat.h>
 #include <linux/slab.h>
@@ -157,15 +158,24 @@ static int create_native_symlink(const unsigned int xid, struct inode *inode,
 		convert_delimiter(sym, sep);
 
 	/*
-	 * For absolute NT symlinks it is required to pass also leading
-	 * backslash and to not mangle NT object prefix "\\??\\" and not to
-	 * mangle colon in drive letter. But cifs_convert_path_to_utf16()
-	 * removes leading backslash and replaces '?' and ':'. So temporary
-	 * mask these characters in NT object prefix by '_' and then change
-	 * them back.
+	 * Absolute NT symlinks must retain the leading backslash, "\\??\\"
+	 * prefix and drive-letter colon. cifs_convert_path_to_utf16() strips
+	 * the leading backslash and maps '?' and ':', so temporarily mask
+	 * these characters with '_' and restore them after conversion.
+	 *
+	 * When symlinkroot is unset, sym comes directly from the caller.
+	 * Validate the complete "\\??\\X:" prefix before using fixed offsets
+	 * or subtracting the NT prefix length below. Require an ASCII drive
+	 * letter so the prefix occupies six characters in UTF-16 too.
 	 */
-	if (!(cifs_sb_flags(cifs_sb) & CIFS_MOUNT_POSIX_PATHS) && symname[0] == '/')
+	if (!(cifs_sb_flags(cifs_sb) & CIFS_MOUNT_POSIX_PATHS) && symname[0] == '/') {
+		if (!strstarts(sym, "\\??\\") || !isascii(sym[4]) ||
+		    !isalpha(sym[4]) || sym[5] != ':') {
+			rc = -EINVAL;
+			goto out;
+		}
 		sym[0] = sym[1] = sym[2] = sym[5] = '_';
+	}
 
 	path = cifs_convert_path_to_utf16(sym, cifs_sb);
 	if (!path) {
-- 
2.53.0



