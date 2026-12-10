Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915746;
	b=I5yYTjDtKNJmewZfKh2aTHWGbQPwC9MHUPyo87X/Auj/ON0TcGSGS2w1agZ4DEhv+XHk
	 +IB2rGpBWpCzl75WBwwJ57wH8VZwe0UfuqpLdhuYXY/xFHWTPoBca0/rdyn/XNKQaX109
	 dBNFA1Ew+vxR2GxkzW1ivbKEZfkifdWQFyoJ4RgJsGXUB5wFlL2Mgya5WOgcN0/NE2exO
	 Oksm4W5sIHzR3Oe+YkJ2Y+UVyfl3RcozLVLQE9MlAl48Z/TKuSG1FtHEFv/RJp5VTKpVa
	 gdN2P+DsiUQTDrAKd/2kqs3T81CrQocbhy/TGVGKUvKdz1aFOwBfkMYUgAY0L1fSgdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1kkFWHfInrw2wXx0dEL9HXYf7pvka+kc1MPfcpaFKg=;
	b=xPRpfZiYXQxap8bZSYG0f6Suf12Q1r/ErOP42YgJ5bRETTZrJnjvR6BGV9LXctxnZ0wB
	 HWasB8ukyhsDeb9JpZYPMNBnSOTPcFwNuSCjaO/G6wZzF63UCaCmFBEGJoP6gCer8sqJ8
	 sJYQeOT4hsgS+LZqcCohp29qqcMt7QsC0X8WOYXW2szdKSS1qeJZe8fTT6sFJ9DMp9ReL
	 kmPtJt64qnTnMhgNlvAdU2IQQOMydqUA58SOkMtthJYyhBMDpZUN8FRTq24EVBd9lsIIT
	 mTCxneXZRbI0rkJBusoa5SwDLlygorh0fLLMkNGfKkzOgHNX3DFAF6fhRMolvOe8eMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s9flr8ik;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93863606A31A;
	Thu, 10 Dec 2026 15:15:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s9flr8ik
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E79181F0092B;
	Thu, 10 Dec 2026 15:15:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915746;
	bh=R1kkFWHfInrw2wXx0dEL9HXYf7pvka+kc1MPfcpaFKg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s9flr8ik74Ewnt7OikaA7OuqcZVxq8Qwxu6jo/ei5sIu6OMYr6Vr3T2IJ8nKnLXgc
	 Yxi2XMqmIok8SAuCMDPzyxYvAuCvxLTbZrmDBSHtf5u/ULlUOSTWxBZvoHLN2YXyCu
	 73OFdTSaH8WuZIPLP9ThZi+oZPkAz8VYXr6g94AY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ruoyu Wang <ruoyuw560@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 103/502] ntfs3: initialize err in attr_wof_frame_info
Date: Thu, 10 Dec 2026 14:34:11 +0100
Message-ID: <20261210134025.943115768@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Ruoyu Wang <ruoyuw560@gmail.com>

[ Upstream commit dd64afb32c4d8d3c934ae84df59a2e463d6fa43c ]

attr_wof_frame_info() may reuse a cached offsets folio. In that case the
loop can fill the output offsets without calling attr_load_runs_range()
or ntfs_read_run(), leaving err uninitialized before the common return
path. Initialize err to 0 for the successful cached path.

Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ntfs3/attrib.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
index 1c089631fc8e5..9f5326012529f 100644
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1424,7 +1424,7 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 	u8 bytes_per_off;
 	char *addr;
 	struct folio *folio;
-	int i, err;
+	int i, err = 0;
 	__le32 *off32;
 	__le64 *off64;
 
-- 
2.53.0



