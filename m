Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384315;
	b=naYEpyZqFPSaXJZqySarEyVreZb2qjkoxmyRnRcqv+XVr0XlX/eVUMU9Ci3CGgy+2HHf
	 StwfofYNs+4OT1t9538neIRFV9Aaw6VpwMVVY9NY7fWNqmC91EGXS76bt7stkBJf290jI
	 kQTI1PLnwPcUcQO5t0BSIUc+kYjTUIl+TNL9uedjiKtkIckgWQLCZyVO6lBDnPZ8He2Dp
	 LpmKIB3LBrSRJXx9ahC+AkMhycjlAn4mdU3w4N/spY/N0Vf9375D0CpHKylvnKkCsO8hs
	 H6x5ZnrGoxyQ2DAIob8Z2ezUnGwbTrtRHk5GlReJY9eV7trKQIzTXXJ4q5ifd3t3W0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lt4JnphdA79AtixqmSSJiRiDDLFDXD3JDOe+uXZ7hIg=;
	b=Cc1EcyHimoO5sPSC4sWHGXEbLDOLDpYnN1jubpN/JzxJrlSjMIlaZcDxbtOSnfp79QwU
	 XjzfH4oKCqpC2796hzA06WBmVYhVqimq9SGZmvgkyWqjUapEApiDiyA3IVaheX2mOn6rI
	 aal1kdmD7rKfw4UJbeEb+vMzUGMK4v+Sd/wFC2GsDDWGC/aNVNK0v1ArzGQxpZZm1KP+S
	 6EySgYMQXtNPmQtTbQFviJ2IkNqTgiTCJFwd7/o4e93CG6DAu5D+YXuYAJboKxmkJIcGa
	 7pyXqsCGPFQQtYCKJNCO9OvujcQFeVBEsTwwBEDOd2m6GtKM5pZc2FdQUzs84FDtJ9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GzkUnckZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5208C606A32D;
	Fri,  4 Dec 2026 11:38:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GzkUnckZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8D611F0092C;
	Fri,  4 Dec 2026 11:38:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384315;
	bh=Lt4JnphdA79AtixqmSSJiRiDDLFDXD3JDOe+uXZ7hIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GzkUnckZ7JHXV4Tg4jGrtUzoiBCi3GITSXwWj5/Rl1m5hF4bkoKs51KzeQBQcYfE2
	 OvUzYd4otYEl0P5TnGr0m7Xurmwb0E+5Zye48jsyZCC3sug93dov26aAnmmboa/Xoz
	 0u4OBFUP7+ZlkJgDM2m4mLSS9DDFAtE5v7+25ric=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+6dcbccedc9ec6452@bugs.sh,
	Xiang Mei <xmei5@asu.edu>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Paul Moses <p@1g4.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0098/1167] vdpa: fix double free of the reply skb in vdpa_nl_cmd_dev_config_get_doit()
Date: Fri,  4 Dec 2026 18:52:05 +0900
Message-ID: <20261204100704.648251296@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Xiang Mei <xmei5@asu.edu>

[ Upstream commit 1f8824fe7f6eaaf2355404db08d3cd05a28aa576 ]

genlmsg_reply() consumes the reply skb on every outcome: netlink_unicast()
frees it whether it queues it, drops it, or bails out early.
vdpa_nl_cmd_dev_config_get_doit() lets its return value fall through to the
shared error label, which calls nlmsg_free(msg) again and double-frees the
sk_buff on any reply failure. The failure is reachable unprivileged:
VDPA_CMD_DEV_CONFIG_GET carries no GENL_ADMIN_PERM, so batching several
requests into one sendto() on a socket with a shrunken SO_RCVBUF fills the
receive queue, and netlink_attachskb() then takes its MSG_DONTWAIT path,
freeing the skb and returning -EAGAIN.

Set msg to NULL once genlmsg_reply() has consumed it so the shared exit
path frees the skb only on the early error gotos that still own it;
nlmsg_free(NULL) is a no-op.

  BUG: KASAN: slab-use-after-free in sk_skb_reason_drop (net/core/skbuff.c:1220)
  Read of size 4 at addr ffff88800d99d49c by task exploit/147
  Call Trace:
   sk_skb_reason_drop (net/core/skbuff.c:1220)
   vdpa_nl_cmd_dev_config_get_doit (drivers/vdpa/vdpa.c:1324)
   genl_family_rcv_msg_doit (net/netlink/genetlink.c:1114)
   genl_rcv_msg (net/netlink/genetlink.c:1194)
   netlink_rcv_skb (net/netlink/af_netlink.c:2556)
   genl_rcv (net/netlink/genetlink.c:1218)
   netlink_unicast (net/netlink/af_netlink.c:1345)
   netlink_sendmsg (net/netlink/af_netlink.c:1900)
   __sys_sendto (net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2284)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)

  The buggy address belongs to the object at ffff88800d99d3c0
   which belongs to the cache skbuff_head_cache of size 232
  The buggy address is located 220 bytes inside of
   freed 232-byte region [ffff88800d99d3c0, ffff88800d99d4a8)

Fixes: ad69dd0bf26b ("vdpa: Introduce query of device config layout")
Reported-by: co+6dcbccedc9ec6452@bugs.sh
Closes: https://lore.kernel.org/all/ILTHcT8oe1HP47sY25JVxssvKmkCTjYlX9Hs%40bugs.sh/
Assisted-by: Claude:claude-opus-5
Signed-off-by: Xiang Mei <xmei5@asu.edu>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Reported-by: Paul Moses <p@1g4.org>
Message-ID: <20260912215401.126194-1-xmei5@asu.edu>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vdpa/vdpa.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/vdpa/vdpa.c b/drivers/vdpa/vdpa.c
index 28a2fb1d0fa45..9c280fcf9df2e 100644
--- a/drivers/vdpa/vdpa.c
+++ b/drivers/vdpa/vdpa.c
@@ -1099,15 +1099,16 @@ static int vdpa_nl_cmd_dev_config_get_doit(struct sk_buff *skb, struct genl_info
 	}
 	err = vdpa_dev_config_fill(vdev, msg, info->snd_portid, info->snd_seq,
 				   0, info->extack);
-	if (!err)
+	if (!err) {
 		err = genlmsg_reply(msg, info);
+		msg = NULL;
+	}
 
 mdev_err:
 	put_device(dev);
 dev_err:
 	up_read(&vdpa_dev_lock);
-	if (err)
-		nlmsg_free(msg);
+	nlmsg_free(msg);
 	return err;
 }
 
-- 
2.53.0



