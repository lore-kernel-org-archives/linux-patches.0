Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444125;
	b=kMMOREqkJDTIEQ27obTwiyj71u8xtNEOzm9n0PKem30ND65IY5qUu4wQRnGwhC9fo7+h
	 7UMP7t0Ogrwr0x8uwDjDJYYqCXMD+C/d810w6RjZ1ORRQsGiAtfSHOGtQtXHmdHPeb7RG
	 +8Y+nW4t3TjcIs8ZxC8+rw+QgTt21swqTe3Ib2bJmTxkt0HhpjDB2pq293/9b6POhuCsC
	 B7Q/TqkargO3Ko4fL/MowU/CICIj0FDsovADwADJxzSAXwK/aTsJemN6elsyESdmKiREE
	 jYZnjMrr5MPW9maYQ4/algpRSd9Zc9HQv2vZPaxafbPQ/wvc+opnSsVkKczmcUz0Sww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S5iup9JPLSYC71QON8m0kGnfJeP0OxzLxFmCucKRUR4=;
	b=uPwDurNREV2xNgMa24E5vu5o5fc0emvN794faEu2S0Eh3UHEzamXwEuBW76vIzctYwIp
	 0X5htR4MsOQdHfRe3hkxiKL/7oZY56IGhDwznpB+A25I+/8hsd5NMiYkffsoC8h+zX4nA
	 xayNP0kxacxwDaUycnjmR92FSCE0OSq2w8+3QEMUVMUm6r1QSfyy9fDlT7f0EYkz2L3Fk
	 u2byvqkNLxVjUPLfFXit43cRUsEfAmKyQaqMIUj4dG7yEtGXEz/CEN1HEODme19g+dMbA
	 CVGAkJJpnHnrhySTveMrvvmpwRLMWxWKAxUe6oZHragw5TD/aW9k+pFuRrkU5h25sow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VRsQmEef;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EC3D606A31D;
	Wed, 16 Dec 2026 18:02:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VRsQmEef
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29341F00936;
	Wed, 16 Dec 2026 18:02:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444125;
	bh=S5iup9JPLSYC71QON8m0kGnfJeP0OxzLxFmCucKRUR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VRsQmEefiJXCXzypU+lidJ0UWM3zQyyXFTxyq3KBlih6+eIiNly9WJ6lX58L7bamj
	 T6rO9B7d47z6VQoHdMJtwkjFQaaw6XJOs8+L/EGB5jOu1424zEl6G5vVA/reqHNwSV
	 vKT3LL69kC+kjeae1946I20RGBDGpnTGx2bwXEj4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ZhangGuoDong <zhangguodong@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.6 630/631] smb: client: fix file name conversion on big-endian systems
Date: Wed, 16 Dec 2026 15:53:26 +0100
Message-ID: <20261216145311.079190195@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
@@ -106,7 +106,7 @@ convert_sfm_char(const __u16 src_char, c
 /*
  * cifs_mapchar - convert a host-endian char to proper char in codepage
  * @target - where converted character should be copied
- * @src_char - 2 byte host-endian source character
+ * @from - 2 byte host-endian source character
  * @cp - codepage to which character should be converted
  * @map_type - How should the 7 NTFS/SMB reserved characters be mapped to UCS2?
  *
@@ -140,7 +140,7 @@ surrogate_pair:
 	/* convert SURROGATE_PAIR and IVS */
 	if (strcmp(cp->charset, "utf8"))
 		goto unknown;
-	len = utf16s_to_utf8s(from, 3, UTF16_LITTLE_ENDIAN, target, 6);
+	len = utf16s_to_utf8s(from, 3, UTF16_HOST_ENDIAN, target, 6);
 	if (len <= 0)
 		goto unknown;
 	return len;
@@ -532,7 +532,7 @@ cifsConvertToUTF16(__le16 *target, const
 			} else
 				goto unknown;
 			ret  = utf8s_to_utf16s(source + i, charlen,
-					       UTF16_LITTLE_ENDIAN,
+					       UTF16_HOST_ENDIAN,
 					       wchar_to, 6);
 			if (ret < 0)
 				goto unknown;


