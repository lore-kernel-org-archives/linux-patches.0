Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439913;
	b=Gt6EPPTX2lhcPCkSv16dFx0NHRS0+iGaOQD7Z0ngyUkhZ+ia/KnjLkML1ZkiONZnMcg8
	 2x41IkmWqT/e8uAAhcEO22wSoAYOSeDB98inz3ZZzw2YbJ4Zz5Ae7C5hBhPRIcn5YXvMS
	 bhP1cEWnM3LDWgLFJzCJVwN2TUhMFzLl5/LKvvWig/eZY12mWtBVdN+QP4aMD9E1vAqoe
	 Mrxqt1dILxEbw83NxMQchGmelf6ysfHX3lS6C8xmGwabAE3+4Hg8WDanCfF+m/uF5yKL5
	 2WT6OwdwLPdDm259DJDZ248I9fJ4tWctzY9mdqbhhgC3vl6q/K5Cs1JEkrYjQkZytxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rk23mNC7K3cgLgJOei/967QPhSPJlt1Ak+YHXjkf0AQ=;
	b=5ZudGYd7g8C5L3NbegHyQzmyG3K5VgkD5ypH1pvlNcbOJhPvtiTp5X0CoGfoNKO4wffq
	 753r+u1+m85kfjJkcoTJoQNukfS6reMwNR+yZ8+hmWI6NnpzTrFx/VbbOHSn1JjkPcxAn
	 iJkIu22nNa+R5qxlQEhW/azMN4sNRjHZEmuQOz+UPaeZu5TCTnzaZ5Kr8EeKUa/eBt5Gp
	 Es/kkZ9DiBiLSmthJsy7mXcVT2nu4vfYALzMp9i94E0SVIZCNZv80MZ5GQedm/5W4AU5J
	 d6LExSbR9E+TSEXpIkwU6ndIleu7+ezCJvdBU4t7kBFoYlDKL1B3vkbARNUhlt4DEGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFh7xZGS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD814606A33D;
	Wed, 16 Dec 2026 16:51:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFh7xZGS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DD281F0156B;
	Wed, 16 Dec 2026 16:51:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439913;
	bh=Rk23mNC7K3cgLgJOei/967QPhSPJlt1Ak+YHXjkf0AQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YFh7xZGSCs5XHakUMU9t077UNaKHaVPbEnimJnaH8c8fF/zsb7rDYTxwgsvriEJud
	 1hGvIfj+MaFpRhsGw6QbE+Wva8l9sJ1gV4ohAo26VkcCgoBo2vgUA5DcvUGRHnxvTZ
	 NNVx8ztok1RYIe3xgO28HQTLUni+GCionWnHkqaY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	ZhangGuoDong <zhangguodong@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Paulo Alcantara <pc@manguebit.org>
Subject: [PATCH 6.18 866/986] smb: client: fix file name conversion on big-endian systems
Date: Wed, 16 Dec 2026 15:52:05 +0100
Message-ID: <20261216145349.680469953@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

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


