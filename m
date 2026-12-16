Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445680;
	b=KvsdcPypkYBew1HGR/S/t4+WOWPLGzHFDDiFiY6jJZXJ/8NaxGB2QC9xJxpNZyzUG5QI
	 gkcyTAuL0BABO70H9Rda1qFJcnp2NbWGj73ZvttYfeT/eixgfIOpjTDQ8JGe6zixBz8G+
	 PQmUxnzfpbgPAh3JhSakkgLDC92liVHMo3uliA+6xqQSS3MgpOHlkXuENpojotAefYL9u
	 8n/i7e8LoVh4+Ulh/vXV3qmy1hSlUC/MUcXLKLe1PGcENUNi2xBTxMBRnuLvGqUq1JkM8
	 GDwNO+hBuogskpZd9ZgHusRpb4az66ocNrJKchzdb1nVEKmle7KKMe/tYQU+ET+MYtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445680;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RjIdxGucmhPMCE630UlzAsWEXRPBBT6GFPiE5N5CdNU=;
	b=dlbEDRN9ciI31cghf0y+uHCeq/qsrrH3HiqCsM5+z6yfhdL0TYKhpazOtJWO49cRPKRG
	 aukJnz23PpzG2RXj9DnFL625fID5IYG2uUDYVZ6H15shMKoYurG4AONOyx+ygmH3Bwq0E
	 LfrEiVg3ISVA4CxeblkmJxZd5QxmEJdJOzqBcaEsm0NIJqoLasQ5YOh36028JU74nSdfC
	 BvwmoVjzCp9zEU3omhjPbI0ua8a4f++BCihZPmMf//m8CpkwunYS6r+OofPRWnxLNO6fl
	 BkHanj54qQJqc2UjzCxg4RqL+gVxfEIGMP12QuEosw3N7N8TV+0lAbha9341IpXrqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ONkM521b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 606EB606A31D;
	Wed, 16 Dec 2026 18:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ONkM521b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B4E4A1F00936;
	Wed, 16 Dec 2026 18:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445680;
	bh=RjIdxGucmhPMCE630UlzAsWEXRPBBT6GFPiE5N5CdNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ONkM521b+mHsPz3WkfwWVYGhmYG4UAmFChgTTPezI4k3+SwTJoyboRHKhIm4ZCymN
	 W9ypA7hzm7p//8OK+7LlXv7PvvkcS0ih39BA277xS8Sw2oRFBl2KtnEojeCTkDxi/r
	 YaqhqIsrkL4RzG6a9xZWUfbfGGB7ZKbDWiH7cWhk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ZhangGuoDong <zhangguodong@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.1 539/540] smb: client: fix file name conversion on big-endian systems
Date: Wed, 16 Dec 2026 15:53:16 +0100
Message-ID: <20261216145301.049715026@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: ZhangGuoDong <zhangguodong@kylinos.cn>

commit 3b709e8700c7c3253fcfe7f94f1e967614d8a354 upstream.

Use CPU byte order for temporary UTF-16 buffers to avoid incorrect
file name conversion on big-endian architectures.

Fixes: b29103076bec ("Fix to convert SURROGATE PAIR")
Cc: stable@vger.kernel.org
Signed-off-by: ZhangGuoDong <zhangguodong@kylinos.cn>
Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/client/cifs_unicode.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/fs/smb/client/cifs_unicode.c
+++ b/fs/smb/client/cifs_unicode.c
@@ -107,7 +107,7 @@ convert_sfm_char(const __u16 src_char, c
 /*
  * cifs_mapchar - convert a host-endian char to proper char in codepage
  * @target - where converted character should be copied
- * @src_char - 2 byte host-endian source character
+ * @from - 2 byte host-endian source character
  * @cp - codepage to which character should be converted
  * @map_type - How should the 7 NTFS/SMB reserved characters be mapped to UCS2?
  *
@@ -141,7 +141,7 @@ surrogate_pair:
 	/* convert SURROGATE_PAIR and IVS */
 	if (strcmp(cp->charset, "utf8"))
 		goto unknown;
-	len = utf16s_to_utf8s(from, 3, UTF16_LITTLE_ENDIAN, target, 6);
+	len = utf16s_to_utf8s(from, 3, UTF16_HOST_ENDIAN, target, 6);
 	if (len <= 0)
 		goto unknown;
 	return len;
@@ -522,7 +522,7 @@ cifsConvertToUTF16(__le16 *target, const
 			} else
 				goto unknown;
 			ret  = utf8s_to_utf16s(source + i, charlen,
-					       UTF16_LITTLE_ENDIAN,
+					       UTF16_HOST_ENDIAN,
 					       wchar_to, 6);
 			if (ret < 0)
 				goto unknown;


