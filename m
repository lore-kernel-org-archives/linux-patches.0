Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442337;
	b=zpUoDIqeWUwRw5qdRAOlQ3VwvfkxuQU0vCbKCsB20T6V+ODgTUta0GuyDZcPc50O9QoK
	 8R4qV+5v7T17lMtsYmdNqZGOkKrnyCbGx4d9mgQgLduUe3FrpLHs/Cni+vMdOGnsgPrX8
	 nP/MAEniNFuPpO86MDL61OEnEJAZZ8vFdbKd5jpYV0Uy5fCxo7SsTa+ec3I2VUV4CiynO
	 Oceuc7fo9LD+Bp97BqRVY2+j/dZXXhfbfieKbJicQ2M6m20FbjIjOGnY24TqJaj8Dcrt+
	 +vvUaM0uDjkiXhcYLg7G2INemgMXO3Hu3ta2Po0z9zCeZJ+MMjHAZXC2fOeDUaaHNeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442337;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kk0hzOn5grYyTcSNxKjJShrAPbi2P76wzhP4bM+Zw/w=;
	b=4wAY92FHo9Iu6yAn4ri3EiqCkpNxDKAEYLdH1wWIWdHPzDWjB6pAUQuIpOfuC2XNe/ij
	 5kI1+nIfLh6u/N8cn1f02WMus373Ju1mIBjjUFHBj0TLB7ueXGQ1fWopQ/+MytZKiMiRK
	 mBMolFJPl9M3Ri9n6EPUaHY9DINNgt5DVnf3nEjUYIFz5wWf/rLlWfvidl+shUEFl4IfR
	 nvdxbH4u8Vzy07LMMoITa/3ZzJXqfOk+hFGcEjOWCpgNOEWOdW184vVGb/+Gejl+yzLVl
	 NCvIVBHRMLtp0SX2CGTfghGaU9pa4iSzPs31LOtDla+RZNAsZX1pETC3p44Enio1V0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KgiMia+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9911606A320;
	Wed, 16 Dec 2026 17:32:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KgiMia+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0792A1F00936;
	Wed, 16 Dec 2026 17:32:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442337;
	bh=kk0hzOn5grYyTcSNxKjJShrAPbi2P76wzhP4bM+Zw/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KgiMia+Sfoq9PEBM65MMs/g+NbBLm7Jpj1KL0MZp694p3KD1PiwY/DmapXWPd2put
	 NSMa1Y5pb2j6nD1u413/ceX3d6kJqx5eocq9m2LUnSSnhPozXkuNjkW2UVX4m7jyCz
	 IIi3muTPjcY8F6XmODjVNuSsJ4107qNRaDT6yjXM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ZhangGuoDong <zhangguodong@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.12 744/747] smb: client: fix file name conversion on big-endian systems
Date: Wed, 16 Dec 2026 15:53:34 +0100
Message-ID: <20261216145325.193394471@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


