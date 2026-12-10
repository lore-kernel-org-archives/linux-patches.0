Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914574;
	b=0Lqmp1jmiCBgvyPQMl967QgMcT2ONgVCzjNIHSSmUGPR3uNNBdIC2BSNWn6ndUClLuWE
	 B+y2Lqv6GijyC/EMMfejfjeykaFiiphvFPS5CfFKzsOt259jCDjAX/8Tyd1we/p9gYYBO
	 EVFAC2YQnDZH5tXX2w3F3VdnfUtii34brWg0sAltRRSDgQrg1cquYqzosdzdHSk5QE0RT
	 GI9Dw3Ns3Ei0VvqnqkPUq4Rj3ClyDX72zn4FmwsAQx/bS0nRcHOpqJ1WKyEcnbZOI+CBT
	 WaWfU9nkvL1QXTO+MDY7p187WHzBjiCTucGjRqi2duNiiEYI+XpfwEOsYczg0h59l0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y/2wOWqbKAnYmpHGhKSz8KargZve1OMdDHCxT0Ys48Q=;
	b=hek43uV4TzG3QFu52wdo23tIVIrHlIspvenZT6XvWZfQRYJXuNahfNwNvhMRfm0E9zBe
	 DCF6QBYv4eDoAj5xH8cyINB7h34XmR43pah74EM6XmN+OAJR3gdPWQrpZr5ZIbKLo12rU
	 rbSe6w6TOSEzy4yrLfPqNhy5ek+mn/LrkLIkNnCIFMUP0ShPFK5SQPTvW/tZtfCjhTy7c
	 znmTK7eCgLLmEfTE80M/yY0ta+jZrFvVkyIkKfRK3OzDahb21GlLxV/Kg7a3QsvAYfet6
	 ZsdyzDdFh6qR6KDE9np8Y4qfC8O9t8VJn9DJRZE4ermomHfEf7Z9uwd3Q6A8Ekr24pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uTSza3D0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 288E3606A330;
	Thu, 10 Dec 2026 14:56:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uTSza3D0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C5AC1F00A04;
	Thu, 10 Dec 2026 14:56:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914574;
	bh=y/2wOWqbKAnYmpHGhKSz8KargZve1OMdDHCxT0Ys48Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uTSza3D0WqOfiyUHAfhSD+NHGaoIFPs+/DgyJkRyjLKCRMLRRJ/3rCnbuu3aalB0X
	 Quio8frpOqy2ilgKSFxFynJLwUDBoFwLFEj2pCXqy1kr7Wi7PKUqku4yQLLV7fgC9M
	 Y2eaF72lMHrH6L/Ijj59A3LmMwts+LM9E7p2CNxQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Srh P." <sprystaiko@gmail.com>,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 317/592] firewire: core: fix use-after-free in build_tree() error path
Date: Thu, 10 Dec 2026 14:36:28 +0100
Message-ID: <20261210134040.459531637@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Takashi Sakamoto <o-takashi@sakamocchi.jp>

[ Upstream commit dc6e8c0b700a8ffc7b1fd5731c8fe8e6727ebc0e ]

The error path of build_tree() calls free_fw_node() from inside
for_each_fw_node(). free_fw_node() calls kfree() while for_each_fw_node()
is still iterating over the nodes. This results in a use-after-free when
for_each_fw_node() accesses the freed node after the callback returns.

Instead of kfree(), drop the reference acquired by fw_node_create() with
fw_node_put(). This allows the final fw_node_put() in for_each_fw_node()
to release the node safely.

Fixes: 05bfb1327dc5 ("firewire: core: fix memory leak in error path of build_tree()")
Reported-by: Srh P. <sprystaiko@gmail.com>
Suggested-by: Srh P. <sprystaiko@gmail.com>
Link: https://patch.msgid.link/20261205063309.57838-1-o-takashi@sakamocchi.jp
Signed-off-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firewire/core-topology.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/firewire/core-topology.c b/drivers/firewire/core-topology.c
index c4a0a3a52b4e0..b54a54776c716 100644
--- a/drivers/firewire/core-topology.c
+++ b/drivers/firewire/core-topology.c
@@ -96,7 +96,7 @@ static void for_each_fw_node(struct fw_card *card, struct fw_node *root,
 
 static void free_fw_node(struct fw_card *card, struct fw_node *node, struct fw_node *parent)
 {
-	kfree(node);
+	fw_node_put(node);
 }
 
 /*
-- 
2.53.0



