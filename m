Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438472;
	b=hs1+vYLLpGOjTODCRTonM4QMUvGQCgpTyl7S5A9vqe88CHYmlxEntObzH6mr/RH9m9xi
	 cxodUWK6HFq6xCLnW8W788+Df1yq/LoJJ30qrLuqkoYdC5X35jV9DV59DQqp0tMdsImJv
	 EFXUF1a31YJYYeiMQE8jdKuTOp00Xf5WyYqNs3dCF+guaN+B9mc2BTI73Xu1NcPclDekx
	 ghdrxIBi3YZ8zxsZd45+7vd0xqy1IOEYSwQn6zteRiBiBKzsdfSnx+L0xJeCMBWwXL9UY
	 Pp4IZjzPj31GA9JT2zydPlPiVuhlRDSBO5fRGnqAXW5unGRDvLmFK+reIccet3O/yRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438472;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pjw/ohlYoVzIWfIwxURVswFExkEyqRujp94w3e0q3qs=;
	b=jFFYK1iaDddjck+FJLP6rNQAsc+FJyJLf45y7zeUMmQF7xKhRcqve0Lik0I/v910jYjM
	 HK7Zg+LzCL/+Hf5XVIDuN914M6ywYOf1PJo8zunM0R8vrSIRyg8TcAvwr7ThlYsG9eisq
	 o3WBGLmElWl0fPP1lFeVF/EijsmYJpA0A5aTuRnooNBSSVWnM59JiExSNYOweXn2tffRK
	 RsPe5PL0Zz9gaZLoT2+9niyHMKrYWL9lNFebLhOv+90H4YVhe9RVZxD1XLA76WAVeKqtx
	 IOp+ygHHFYkZCVfSPYnuZH2RTfNvx0fadTK9rNuLQdCf3kIBLiRCwmyS7WTj2mo/ZOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b73RjmcE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BC66606A31D;
	Wed, 16 Dec 2026 16:27:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b73RjmcE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0401F00936;
	Wed, 16 Dec 2026 16:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438472;
	bh=pjw/ohlYoVzIWfIwxURVswFExkEyqRujp94w3e0q3qs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b73RjmcEu4hZdG31ZpFtCJka2jkmT5rYXT3RVXJoTlPJgdJRw8SCHSki1+ssUN7jI
	 Pp6y7tLXOLFf7oTdZK1/Si53Lz+09SFjLgj9tPc7TZ8qz5GkxcB8oAUKDEUKqpOZwV
	 KpSzGqT+3kXDv08HrLpedbcYEGQbsounTYhPRUqI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalpesh Solanki <skalpesh942@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 306/986] tun: disallow setting ARPHRD_MCTP link type via TUNSETLINK
Date: Wed, 16 Dec 2026 15:42:45 +0100
Message-ID: <20261216145336.692061371@linuxfoundation.org>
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
index 5500413d3be06..6888071d75ab2 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -3280,7 +3280,8 @@ static long __tun_chr_ioctl(struct file *file, unsigned int cmd,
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



