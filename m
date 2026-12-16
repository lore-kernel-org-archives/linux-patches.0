Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442982;
	b=gGIxbJ1HChkSmQqo9kXwkXI7fR+3sgmZ+DAGQvR/evNuo2nCsPm7jMT5y4jtjettpoJm
	 QaPUq0u07Mn5IPPrCrHfbwKKoN/B+5mJSbpVoSE+HYq4Ud4yLvG62R6ir+LjwXrEseNn3
	 fqxU4LLTcgWkkn4eH0eZV7NX1dVPxvxpjN9kcbyWGsFHZcZAYA30GpWNxnBTcuiRxhdB6
	 JoT2JWSLTQrRPfGdgzmLWGhnRYHhKPghzUvj83K6TgVRHR5WDnlS6+RbgxEUO1sdz86ay
	 2O5yx0iEwn7Y5xKgWvzJkSvoHhUQTKmW0Mg0Sk3ZUpIhHE/K1OVTwiF8CgkLPE11r3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fucjhbovQAmOmijP/2PRGw7WkVjfedmrUL9ZMGnG+ac=;
	b=1IC3fTOpFQ2VVNrYTV4l/LYQTvsKYJPk7M5Ul1r1ZayNRe66BI0vhlTl0EYBmm7+4MZT
	 ueV2TL8ev70pofP9CY4Gl4bOwJrWKAsEDcfXeDq/8sqCxhD4NdQfyMYgE9Eta+IhfcCUU
	 tTf+g0XhE2wgLTlTqTuQKJ+15YEAm+ISJlOtpClToj7S+iBFCba6eGCHEcH6Fu+GRtVmf
	 t3jxNc6eK7lxgCt1rgOtjvGtWs802XsuDrU64DTkLlCl+fjOBvT1lAXpOb0FjvWC9cUiW
	 3ByNmRryQbwS1Pt74gWN1G+YXaHIvAHZ6ZO0yt51stZLmu78FPwpkh1b9aPDg/jJ+gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="M/cSRrMf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 588B2606A31D;
	Wed, 16 Dec 2026 17:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M/cSRrMf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD8091F00936;
	Wed, 16 Dec 2026 17:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442982;
	bh=fucjhbovQAmOmijP/2PRGw7WkVjfedmrUL9ZMGnG+ac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M/cSRrMffexrheBqCeiw1JR2ZZ8IwNgmnZNyK1b37MSs60ghzFn5V5f5uWfkuybh8
	 Lbj2Sf6oGXym1o+1CrLD0VOFZ4uGMml9SfgeaU3GMfQGeK4zAIwsbLvf4BOJZ63wOW
	 RNBMZ8x2beyfu0W1DU7+g46fUvOWYE69FEEmQ5c4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 229/631] tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK
Date: Wed, 16 Dec 2026 15:46:45 +0100
Message-ID: <20261216145300.219262005@linuxfoundation.org>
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
index d876b4a365204..0c42c9c0392ed 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3303,7 +3303,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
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



