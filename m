Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433796;
	b=uKn9lAm3qiheU+aVayOWMbWsdPGgwKcFXaswF7GntBMzub0g6bv4TdnHuy8WeMx3lAPs
	 aD9TjoiZO/UNkYzOBRdDobeg1HKFoRFfqkFtupITboEybzDn/Grtcv2SNW/8PvnjYBBe3
	 Cb0hFeyjFjbsdbOePo5fTRVksqjmyQIKPfT9/UhsZXvB+svxFR7trGKyeM7x0KAQR69Qa
	 eyuZGbAJX8Cx+e7OSTKEE7JxuMG3LRPu25Yuj7ijBN9MJLKd7X7lOdzk5Z0CuyR1wd9oW
	 QVtbaUcaa+yNNGLltNc0YC//QP3OmO35SLtwY8tDb5WaiPBWjClVlMWrD/5zUwZpovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433796;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pREdCYMiWmmx/ckx4RfhRCB3ia8PbF7RixfVdW/pqQg=;
	b=K+s52RIeVlhdunM/SmY4x4hjIA/LI9PgYnzydBCDV6oxBGmX/eU9jcaXYBQgZMGi3URY
	 ot5Acb74HjEjwUxzrWnmr90ajcIRn7mqP0eIAlOYs/fBUnp8+etYy1g6HesanEI0g9tto
	 Gd7P6WYhOXAG0nnVR0mt5AgQnz0+HHK6cUEMcTHeyH7iQU1U4b6eAtpegzYX1NMWedAdk
	 6hjwGT0mDosnlIwCJ1FE0ZbwV+0xgOCca98Ry3f1SCgqs29ofXsaLZcWBSUe0ONX6vvXe
	 KYCSm4o1M2uR/3sfPullNI5Fi6+6BERATu97/Ta9uJt+IE04DcSSz8XsoeMq/JwLxxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aQtf2Ffx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C17F6606A31D;
	Wed, 16 Dec 2026 15:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aQtf2Ffx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5481F00936;
	Wed, 16 Dec 2026 15:09:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433796;
	bh=pREdCYMiWmmx/ckx4RfhRCB3ia8PbF7RixfVdW/pqQg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aQtf2Ffxr160WCXwVeYScn4Y1hw1WB0ynTLloqy3aG0LEsbV6FNA/ziDOIUqrMktH
	 WEr6GvAH9b5gpP3Jl1CH9o6Z6vPcK9M02usLJhZ+KMfI5gDCHCE5jXkB07S89SQLWg
	 vopbJ0QMIiIoXUNu3io+MKX3HObwGXFl/KHCv/wE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0325/1124] tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK
Date: Wed, 16 Dec 2026 15:41:06 +0100
Message-ID: <20261216145350.585091335@linuxfoundation.org>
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

From: Kalpesh Solanki <skalpesh942@gmail.com>

[ Upstream commit 0a3778b93be43f80ac529a1305a521ac55207a95 ]

When an IFF_TUN device is registered as ARPHRD_NONE, mctp_register()
attaches an mctp_dev context to it. For ARPHRD_NONE and ARPHRD_LOOPBACK
devices, incoming packets in mctp_pkttype_receive() invoke __mctp_cb(skb),
which initializes cb->magic = 0x4d435450 and zeros cb->halen.

If a userspace process sets the link type of the TUN device to ARPHRD_MCTP
via ioctl(fd, TUNSETLINK, ARPHRD_MCTP) and transmits a frame carrying
protocol ETH_P_MCTP, mctp_pkttype_receive() evaluates dev->type ==
ARPHRD_MCTP and calls mctp_cb(skb). Because frames allocated in
tun_get_user() have a cleared skb->cb and were not constructed by an MCTP
hardware driver, mctp_cb() trips:

    WARN_ON(cb->magic != 0x4d435450);

On systems configured with panic_on_warn=1, an unprivileged user in a
user+net namespace can trigger a denial-of-service kernel panic.

MCTP communication over TUN interfaces is designed to use ARPHRD_NONE.
Setting ARPHRD_MCTP on TUN is invalid and has never functioned. Disallow
ARPHRD_MCTP in TUNSETLINK by returning -EINVAL.

Fixes: ff4cc3ac93e1 ("[TUNTAP]: Allow setting the linktype of the tap device from userspace")
Signed-off-by: Kalpesh Solanki <skalpesh942@gmail.com>
Link: https://patch.msgid.link/20261112131056.234801-1-skalpesh942@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index fc2f0d56bb921..2fa93a38d4639 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3414,7 +3414,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
 			ret = -EBUSY;
 		} else if ((unsigned short)arg == ARPHRD_IEEE802154 ||
 			   (unsigned short)arg == ARPHRD_IEEE802154_MONITOR ||
-			   (unsigned short)arg == ARPHRD_6LOWPAN) {
+			   (unsigned short)arg == ARPHRD_6LOWPAN ||
+			   (unsigned short)arg == ARPHRD_MCTP) {
 			ret = -EINVAL;
 		} else {
 			unsigned char addr_len = tun_get_addr_len(arg);
-- 
2.53.0



