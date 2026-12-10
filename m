Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910455;
	b=M6ctZCHGgC1a+VS+HXgEqhiBmVSk4Wo/fef3KfI4BIm2Yqzff793u7gmAcwJHqL8NiuO
	 QDQVixYvJBZK4EjJY2XDbtO7YFqzTB3SWM+xDYN+ve9eZEKBI5maGvXB+Qmko37qAOU/k
	 U6tU77gVt7qWVWZ/Ah9WPx2ku5V6WnRgBT7syrxaENxgoxKGWX8MDh36qMO56aYA45YXp
	 SgNAdfIN473BPCHPubYym8jIThf4AEGH+JCrA3OCFz+pSDe69l/K09xF5L0Q/OZVBwiYj
	 AVCdqr713egz1C31GswCmXWKEXPOY63GsyxR8VFHsp/1QGLeVwHlD7PHeh+Tp/sIfsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kGhdif1okP0JYGdPkc92BW4297fZ5D57TJhpgg/AYg8=;
	b=iFae3lfshhdwGwMkhWqFtGbgwj3yVebEHQ1Mo/cGbBG4qcrRaZTM3V4I2Arc3h0OHo2s
	 bvpBDAog0IWSA43Hrmwcb3yAanokt4lPm079xlGdccpfcfLufzLQ5nk9wQOCmjqDbeb5a
	 qXd6ulouXVgYyIchIxf2GPkb6ttbqU//zvbGsZlx2z8s5E2xVVLSvRu79EpatgpBJP0BI
	 QmFjA/5XBAHLcq9z8eT0tCpwl6NoVodNnf3PXOi3pCjKJUkUBvVseoF6GFgU2FPsuoX4N
	 9lD8RaPy4b7UE2rNX/EM+Ir84hB98PsRn5F54jBX39o9d96QfUTdaGv77MEyy+lADLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="OtHiV/LH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F85606A31D;
	Thu, 10 Dec 2026 13:47:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OtHiV/LH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2361F00A10;
	Thu, 10 Dec 2026 13:47:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910455;
	bh=kGhdif1okP0JYGdPkc92BW4297fZ5D57TJhpgg/AYg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OtHiV/LHy6w3bMP0HShKthB5O0hjUFTBtFwnbEp31vG/0ZwX9hKATdgxMPh/MUU8E
	 0JdROhp1MIXu/Vyk+Oknrd+M8rlEsYeMuytX3MOSiKNRXJcWHNkshWw8P560CbRx1F
	 S8pHuE8/rByhNNYy2L1saFvn3YzSBbI+xiluDDXE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SeungJong Ha <engineer.jjhama@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 081/509] net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open
Date: Thu, 10 Dec 2026 14:33:48 +0100
Message-ID: <20261210134025.503210987@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -1712,8 +1712,10 @@ static int __dev_open(struct net_device
 
 	ret = call_netdevice_notifiers_extack(NETDEV_PRE_UP, dev, extack);
 	ret = notifier_to_errno(ret);
-	if (ret)
+	if (ret) {
+		netpoll_poll_enable(dev);
 		return ret;
+	}
 
 	set_bit(__LINK_STATE_START, &dev->state);
 


