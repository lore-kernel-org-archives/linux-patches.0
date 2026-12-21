Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868626;
	b=w07/gTtkgjU2d3fa4R1sEeTH53Wqs69SKLiyPm8r8xO16X8eznO22AZBNsq914NbUuW9
	 oyMw+j0yjLEAgREFyei5ndYoAjOA/puVlU4WweC3zFhSn6ytvVtPOJCmX7d0Gu4TFGdVH
	 bVOsJUUyZGSWNNro2UJ6bk1fQp3/8fkq9imbiJjs9QRC70G37JXkADsPbzVoRH0havs3L
	 SMswQbYPji+qhsxtw2dtwm6deqxKYWA2T5nAPdFCtOy9QhK/EDAhKkCM0XzpzmcInAYIQ
	 TPPBwiJL61+uMdYBZg0a9ofsxn3HRr28+F7o/mwSXrCFdQR0EoGuoMxXcVSSDi9nQWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868626;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YcOwDYclSrBlL01htkdj9ZnO8FLFp5295Fshdvi5GII=;
	b=ohq1Ku8Y35zQNRVuzjWBzKrCG3oEuONJ2E80GwEMRwzZj5+9a4ysE2aSFcEDWV8GR6zD
	 dcYDPCRmqsXL3gEa4q9yFu/dhYGeC/AbiHF/vEbZ6Mby8reXwqAjxcRFgK8tLwmlNTlkf
	 Ll2wASCmtRvrdnsu9ykjyJG+gTuyJrOmLGL54bUBI42Y8GCNDbowL7GUubhrZWix6vVNv
	 vHfELkXs5mbeCVrt2M/WBNzug1uo5NRaCDDKR8vDAk0m1u9ShZ9V5hm7/VNNx/2nc+zbu
	 pTO4ywymqbEzsCQO+k780ocqNMjXY67vRZ9VC9LfFUE9zSVZpGV7rJ3+CTPznhFmNng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VcgT+xas;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DB10606A31A;
	Mon, 21 Dec 2026 15:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VcgT+xas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8941F000D9;
	Mon, 21 Dec 2026 15:57:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868626;
	bh=YcOwDYclSrBlL01htkdj9ZnO8FLFp5295Fshdvi5GII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VcgT+xas93v4kqHdQKZLM8MI6fLFGMXTzfGxjqmSCXpWfWxag6tWPNAeFBm0O2zAU
	 K5KHWYGMx5lUAEcZkKMA8GkZeLTSFZFvSPooxzDkGwh+6iemNeKsEIOXbdhE1K9Kfb
	 7aYjvYmOMi7XkNZl5xciTaHU+ALS4pH7KAzK4K/M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jaeyeong Lee <lee@jaeyeong.cc>,
	Martin Schiller <ms@dev.tdt.de>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 070/359] net: x25: serialize route updates with device teardown
Date: Mon, 21 Dec 2026 16:49:30 +0100
Message-ID: <20261221155107.636762201@linuxfoundation.org>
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

From: Jaeyeong Lee <lee@jaeyeong.cc>

commit 45bacdddb52a72fa32f4e46eb00b5f4219c46d97 upstream.

X.25 routes keep a net_device pointer without holding a device
reference.  They are removed on NETDEV_DOWN, but x25_route_ioctl() checks
IFF_UP and inserts the route without RTNL.  Device teardown can therefore
remove existing routes between the check and insertion, leaving the newly
inserted route to outlive the device.  Reading /proc/net/x25/route then
dereferences the freed net_device.

Hold RTNL across device lookup and route update so NETDEV_DOWN cannot
pass the check before insertion.  Also remove routes on
NETDEV_PRE_TYPE_CHANGE and NETDEV_UNREGISTER as a final teardown
safeguard.

Signed-off-by: Jaeyeong Lee <lee@jaeyeong.cc>
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Acked-by: Martin Schiller <ms@dev.tdt.de>
Link: https://patch.msgid.link/179664974081.59020.2605713911817216042@jaeyeong.cc
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/x25/af_x25.c    |    1 +
 net/x25/x25_route.c |    6 +++++-
 2 files changed, 6 insertions(+), 1 deletion(-)

--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -228,6 +228,7 @@ static int x25_device_event(struct notif
 			break;
 		case NETDEV_PRE_TYPE_CHANGE:
 		case NETDEV_UNREGISTER:
+			x25_route_device_down(dev);
 			x25_link_device_down(dev);
 			break;
 		case NETDEV_CHANGE:
--- a/net/x25/x25_route.c
+++ b/net/x25/x25_route.c
@@ -14,6 +14,7 @@
 
 #include <linux/if_arp.h>
 #include <linux/init.h>
+#include <linux/rtnetlink.h>
 #include <linux/slab.h>
 #include <net/x25.h>
 
@@ -174,15 +175,18 @@ int x25_route_ioctl(unsigned int cmd, vo
 	if (rt.sigdigits > 15)
 		goto out;
 
+	rtnl_lock();
 	dev = x25_dev_get(rt.device);
 	if (!dev)
-		goto out;
+		goto out_unlock;
 
 	if (cmd == SIOCADDRT)
 		rc = x25_add_route(&rt.address, rt.sigdigits, dev);
 	else
 		rc = x25_del_route(&rt.address, rt.sigdigits, dev);
 	dev_put(dev);
+out_unlock:
+	rtnl_unlock();
 out:
 	return rc;
 }


