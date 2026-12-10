Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914107;
	b=qKk8yy1mIuivxVqui5QI6HoVFeLmjVQp7qEL225/SLls+9sLCortcJuWSL/CE5/RMvDk
	 ldlR1AX7mgK+StcFDVKvTliRnVEz2CkwTOl7iH9rNTAEi1u1jgIJqihqxCBWtif/HOhja
	 jXjFlwCif/goFjdjmSZ/TbAeM/z0iB8/YR5Yy3zEqtUshvUuOxKqLkG/LfG7BWgwfVmSq
	 kreQO9kfAv1LzXqUS0lzDRDqC9mtac10eVOs4mfgiqNi0qTnnFPVKbJEDAY3EmYI2azVa
	 kiYQR8HOwLYMD6OON7W4EfAdafHwaqQfWoQglNFmK43b5MyyznzvQUE9VPwKYM7gxaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q9zZ4GijzmhEDQe+PGX56n1B9fBo7KiMd0ydQuhR9GQ=;
	b=CvDAlcy2bGmN5gCJQ9z32RBtidlr7lD69Q4QOSTE0rVeooZG6yllWW8LT19l9ipXBEJN
	 px53NqsABIO07R0UAoZnup8Luq4a0zYPZUVUbedjLSQi1pcWXsu2gPblgKuY5w7HWcmNt
	 DpYqnkkpBtbS0AjmF5AZNKpuOhlemwL8fKB0r/u28qpZ1okaZ5OxGVvJ2BuVr5rjK3RHc
	 z4B99Nwc6ejM9ZGkOFbWagM/AKR33KZBKKiMK7IEmAi/+vgYekNJeoe0Wv++uARhCRiNX
	 +VO5Z1up1R+wnVcAo8PZoeczcaRPUM48+ugX848paaZUvtcv84BWkdaDWo5DtV1fASQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jOY8g6Nk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818A4606A331;
	Thu, 10 Dec 2026 14:48:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jOY8g6Nk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18B41F00A06;
	Thu, 10 Dec 2026 14:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914107;
	bh=Q9zZ4GijzmhEDQe+PGX56n1B9fBo7KiMd0ydQuhR9GQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jOY8g6NkReAuNbG9i963ZZ+CrNMTKLdRd3Y6GQiEeiRrCC82RRKIBV7/CjUUsOWZK
	 gl79Wc6GFIrw2wqrJTFHNUA0Q22CcVGU/4bSE8d4qt8cqzn9dcdBFa+BiM+3MMDtZO
	 PQNsybnIR3ie3jHG3Yh446jNt3fQJB5KJEA7WGGk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SeungJong Ha <engineer.jjhama@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 151/592] net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open
Date: Thu, 10 Dec 2026 14:33:42 +0100
Message-ID: <20261210134036.294352005@linuxfoundation.org>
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

From: SeungJong Ha <engineer.jjhama@gmail.com>

commit a233b32f1a124a0b878071aa75f3f85a6f1bccde upstream.

When netpoll is attached to a device, __dev_open() takes
npinfo->dev_lock through netpoll_poll_disable() before calling the
NETDEV_PRE_UP notifiers, but returns without releasing it when a
notifier vetoes the open. The next attempt to open the device then
sleeps in down() with RTNL held, and every other RTNL user blocks
behind it.

For example, with netconsole on a wireless interface, cfg80211 vetoes
the open while the wiphy is rfkill-blocked. Release the lock on that
path, as the ndo_open() error path does.

Found by an AI coding assistant reviewing __dev_open(). Reproduced in
QEMU on an unmodified net tree with mac80211_hwsim built in and
netconsole bound to wlan0:

  ip link set wlan0 down
  echo 1 > /sys/class/ieee80211/phy0/rfkill0/soft
  ip link set wlan0 up    # fails: RF-kill
  echo 0 > /sys/class/ieee80211/phy0/rfkill0/soft
  ip link set wlan0 up    # hangs in D state:
    down
    __dev_open
    __dev_change_flags
    netif_change_flags
    do_setlink

With this patch the last command succeeds. Selftests were not run.

Fixes: ca99ca14c95a ("netpoll: protect napi_poll and poll_controller during dev_[open|close]")
Cc: stable@vger.kernel.org
Signed-off-by: SeungJong Ha <engineer.jjhama@gmail.com>
Link: https://patch.msgid.link/20261118-netpoll-preup-veto-v1-1-7d3fdf101d3a@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/dev.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -1540,8 +1540,10 @@ static int __dev_open(struct net_device
 
 	ret = call_netdevice_notifiers_extack(NETDEV_PRE_UP, dev, extack);
 	ret = notifier_to_errno(ret);
-	if (ret)
+	if (ret) {
+		netpoll_poll_enable(dev);
 		return ret;
+	}
 
 	set_bit(__LINK_STATE_START, &dev->state);
 


