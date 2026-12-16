Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441076;
	b=mzBilkZ9HEujGkMG3bNqhpx+YmQNVkbZItUpIdu0v0AGy8XLlaWh2FxTGjq6vOJfVK0Z
	 cq4XOEAutPJvLpx7dKT9YO0FY61bjJ0ZbqJEOZ1AjsdAr5fcSvtMs4TT6Q743qDW8gJvy
	 jGW6wZDZEDBWSVXgKe1RHgTs2If8YKARpwJiPHoMwDmR0LrIve8AG+S0rhGdbADZUZw3/
	 LDD3O/IOpojkfVrkj84rXMs9TiXW3myInppDxV9tnyOnURgFBVJr+Q12WKTAoR+D8atBl
	 2rRCNgew5cK6jRmhfuB5fx7LCbDneNVJfgrL7E4BOOF65rzjXGGpkl2BM0OWXXe78qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gfm6cQZe8WvrN5WpuRXyb8Eh+jDGMRf2bcIgDKD4BPc=;
	b=YZQcP9XEw764F71tMnZ8QIgnyXV241Tt9YXYikDGhIruXxm2FukOXvo2xzBY++qimMVC
	 GZprtg0Zai+3AHc508nJNMZFLxk7A4qJRqfSAIWIwz69UiHYXIeEhu5Sg3xKxv2+WjKeq
	 ADvI6Q/ctHZ40WHjRV5YbOl+Jz8XKB05s5GhPDBXaj9unmWL0yqz5hDV3wPCQA0f5cuUD
	 DR+3X4wrqBPbScZXg4oqM10rzkzUYPVv3W0+fy6+oyaf0Bg/PoGTZQ8/HXq/ySbxvQNil
	 KgfymmUbn5FwBl0ajalNYnZa0iWvJ5l+Yr0Aqn4Z4/ZkxHx4nJZcE+3ocedKb51X7Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D0K096/Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85318606A31D;
	Wed, 16 Dec 2026 17:11:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D0K096/Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2AD1F00936;
	Wed, 16 Dec 2026 17:11:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441076;
	bh=gfm6cQZe8WvrN5WpuRXyb8Eh+jDGMRf2bcIgDKD4BPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D0K096/QLvSCQw+GZvSx6JQIn85XeIpjFLAaVMN60DbKemNLwvDUGqhTuOK5Am/K4
	 3M9ITOBm9CYxbWhY2GoTTPrPbaxqECmdF7ZJA6yJAGWCZukMilHiVg6s3X0TJKzyWI
	 9F5USoM3L8LEFBqdAs4dN/oROs90ucVowY8i5gFQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 294/747] tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK
Date: Wed, 16 Dec 2026 15:46:04 +0100
Message-ID: <20261216145313.862465762@linuxfoundation.org>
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
index 9662d2a8cd9de..75746b67e8e58 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3315,7 +3315,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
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



