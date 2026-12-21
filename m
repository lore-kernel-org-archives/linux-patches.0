Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869355;
	b=lIIbCUCngDCwNVEYEmoD/FS1OodyROWI2J6k/haTiJcmQxYfMscPLYXJnWwI//VtKQzU
	 BlElLjDhcC+rYFaV47/yQWBGHXtUbY+SRPrlOOF/XjI/6pJsxjn+8qmwyvhDEiW80em08
	 uEzoDjRomvxIqBPzQb7yfqxTKagCfAwZPSmUhQOGGsj0urThXX7W+CdktRtG+bAQmJJFz
	 gLieISkbBh8kNCVwlCCV0J0XZwGDpQdb8VDC76XDCkVhSxzGE4W8HMyo82FaKMfbK0GHD
	 QEh2jYWldavub9xryjjzt+fI0zZeiaaqJy76u+aZGg5q+fxElLXyXijrcT1uaKi765g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ifE0wvuZ8HgEZ0vHZ4HvLMrz4nO5HKAQk0E2k3Qg9uo=;
	b=ht8aK8MFm1o86/85yfht30LToftdJv8deqjhElZt9J06ZrLkTXRThvVUeLJxhPVM2YR/
	 HjfDkWpCFOCV6+cSmZtyC+kGC/5MjTqCp1OgiGp81Y0Nk0YhL/yHMJX/TVrSwVuLJ3jGc
	 +jp3b6KxFJuwsahg6pSKfOfqI5cQAJZGeqPmcH8efQIVE/8z5v0Swdj7KZhIe2ug85sjZ
	 JUSBcbgC+SDBMNJ6Us4Nhk/mv8RNQ86xrlRnJtLMDj8qJ8heQ+1/82BTOz90+CStiVR9Z
	 LIW5IImPy6FGsHEEhF/pJnj7Bb5uQVE/oZ8MlVkptJzpyCyzIVCM11jdjIi5BGQ5m8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qjXNN5hf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47B8D606A31A;
	Mon, 21 Dec 2026 16:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qjXNN5hf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA3A61F000D9;
	Mon, 21 Dec 2026 16:09:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869355;
	bh=ifE0wvuZ8HgEZ0vHZ4HvLMrz4nO5HKAQk0E2k3Qg9uo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qjXNN5hfQU0T6+YzNZ0yqcfb5So6zwXaNJCSDYiDNtDCs6Ri0JKUVfEMhvHZE6Ify
	 fmiuUs9rw1OmDQU1/2X9HiLjqDyC+nwA2+58Jj3GxjT1P7fP1i1Tjf5IDjGsFAcKuT
	 n+R3N1akJxOTegyOUtJu53aId57I2uXB1axoblaM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Willem de Bruijn <willemb@google.com>,
	Kyuwon Cho <kyuwon.cho@skku.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 320/359] net/packet: reject MSG_SPLICE_PAGES in tpacket_snd()
Date: Mon, 21 Dec 2026 16:53:40 +0100
Message-ID: <20261221155113.462246252@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwon.cho@skku.edu>

[ Upstream commit a219d9ce3b857f5ee15fd9c410213d24e78a56e4 ]

With a TX ring, packet_sendmsg() hands the message to tpacket_snd(),
which sends the frames queued in the ring instead of msg->msg_iter and
returns the number of ring bytes it sent. That can be more than
msg_data_left(msg).

splice() to such a socket goes through splice_to_socket(), which passes
pipe pages to sock_sendmsg() with MSG_SPLICE_PAGES and then releases
pipe buffers for as many bytes as sendmsg() reports. Splicing one byte
to a socket with two 64-byte frames queued in its ring returns 128, and
the loop releases an empty pipe buffer past the one it handed over:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:splice_to_socket (fs/splice.c:827)
  Call Trace:
   do_splice (fs/splice.c:863 fs/splice.c:1304)
   __do_splice (fs/splice.c:1386)
   __x64_sys_splice (fs/splice.c:1583 fs/splice.c:1565)

MSG_SPLICE_PAGES is in MSG_INTERNAL_SENDMSG_FLAGS, so only in-kernel
callers such as splice_to_socket() can set it, and the ring path never
uses the pages they pass. Reject it with -EOPNOTSUPP. The non-ring
packet_snd() path is unchanged.

Fixes: 2dc334f1a63a ("splice, net: Use sendmsg(MSG_SPLICE_PAGES) rather than ->sendpage()")
Suggested-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Kyuwon Cho <kyuwon.cho@skku.edu>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/179703552431.3535708.10498891985402384778@skku.edu
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/packet/af_packet.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/packet/af_packet.c b/net/packet/af_packet.c
index 710e65c02ed2b..da1080dd83565 100644
--- a/net/packet/af_packet.c
+++ b/net/packet/af_packet.c
@@ -2791,6 +2791,9 @@ static int tpacket_snd(struct packet_sock *po, struct msghdr *msg)
 	int hard_header_len, hlen, tlen, copylen = 0;
 	long timeo;
 
+	if (msg->msg_flags & MSG_SPLICE_PAGES)
+		return -EOPNOTSUPP;
+
 	mutex_lock(&po->pg_vec_lock);
 
 	/* packet_sendmsg() check on tx_ring.pg_vec was lockless,
-- 
2.53.0



