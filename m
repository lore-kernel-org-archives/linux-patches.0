Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436409;
	b=d4XDEj0W9N7y5AMmbtR+M4G9Z2XpWtnCpMiBZ339VyQKw2VpSSNg2Nc3G7Xr50rsTPvb
	 EETdkHLPHZsq/m7mCaI49uLU+LryGShb5YRFE/BA8+Tbbv8s4Rtl0ysb5RdkqHAcjtyXb
	 AF49i8P+MvR+Y1FkAkyjnYOdi4m/8iHHGZGAJYRfHar+aoScebdeNF11VdxOuyjXAGxdX
	 o6xbYnACPvAWDavIp4GLJdzI0CizcmKVh+Vkbef2qg4dmwePnZHcgxZ3u/BIRKyQPTKcx
	 koSST6zeEFbRYW845IxdZ10D6vPPes+qwhfZ4M8gcnqyPIEKNRSl2Qcdhc8BtJyoPdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436409;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wFicQAhJsCMuHyOu5/BfBK69nHzEva54lZSgVC2TxsU=;
	b=UzWbPDsLE01A3XURumvGCIfkc6Hc+1MHaB9Nq7QoU4QJyCL502mfV40Z7uNhhFtnv7P2
	 Q/7TYVOcTlOricTUDelTNE/LVW5QNY7kPkRI2/v629yHvh62FA5eg6pIUA3iVnc24xxU1
	 lPTrfZXB8L2Nn+P9n/nowZ7BGJtIOS9hQBt9ruxZucWui3pbUXqoVKZe/xsupSF1nrJDe
	 rZzoqp3cUaUqg3OeowqQKCkWRoEuubv7GIxUCaQvh9wwCfRAAHpRqsM2wCUdpyAmZjtgx
	 QfSxFPgJdLNZgj7X2cDPXSIZ9YhKzlrKm7+UH2XdSsfl9BpNBXNOkt94ra8olYFi0dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kv1YS24T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA71606A329;
	Wed, 16 Dec 2026 15:53:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kv1YS24T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A1721F00936;
	Wed, 16 Dec 2026 15:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436408;
	bh=wFicQAhJsCMuHyOu5/BfBK69nHzEva54lZSgVC2TxsU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kv1YS24TRn7AqLWkT/wSr6Q/NQ67cFSUQRvbcy9EUNgP3dc92KUw9HAszA2Ip02wD
	 cxj87eHuY6C0qvz4j89334y4fXcPR3Yue+stMZgNzERYRTANiO3j0ERIxpMGuwM4T+
	 Di08hBBn/ZpSxXqTelGLWzSS/b+TfciywF5PG6/Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ZhangGuoDong <zhangguodong@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 7.3 1045/1124] smb: client: fix file name conversion on big-endian systems
Date: Wed, 16 Dec 2026 15:53:06 +0100
Message-ID: <20261216145408.949771271@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
@@ -92,7 +92,7 @@ convert_sfm_char(const __u16 src_char, c
 /*
  * cifs_mapchar - convert a host-endian char to proper char in codepage
  * @target - where converted character should be copied
- * @src_char - 2 byte host-endian source character
+ * @from - 2 byte host-endian source character
  * @cp - codepage to which character should be converted
  * @map_type - How should the 7 NTFS/SMB reserved characters be mapped to UCS2?
  *
@@ -126,7 +126,7 @@ surrogate_pair:
 	/* convert SURROGATE_PAIR and IVS */
 	if (strcmp(cp->charset, "utf8"))
 		goto unknown;
-	len = utf16s_to_utf8s(from, 3, UTF16_LITTLE_ENDIAN, target, 6);
+	len = utf16s_to_utf8s(from, 3, UTF16_HOST_ENDIAN, target, 6);
 	if (len <= 0)
 		goto unknown;
 	return len;
@@ -518,7 +518,7 @@ cifsConvertToUTF16(__le16 *target, const
 			} else
 				goto unknown;
 			ret  = utf8s_to_utf16s(source + i, charlen,
-					       UTF16_LITTLE_ENDIAN,
+					       UTF16_HOST_ENDIAN,
 					       wchar_to, 6);
 			if (ret < 0)
 				goto unknown;


