Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915707;
	b=x0KYOyfAB1MokB3nZeGjIxrYyRxFzVah/V5Ypk1tL9rWITF6o+bG/LuGcdVmg6Fz0MwK
	 WrD/+mOOIck4ZcE9lvbyfK/A321oM9rldtWGsK7M8SJrwqclJSJbN53gTePB127Lk4ya2
	 pWHM9aNdUCDMPpUhHFv8Cr7TV4n8MEs3F7z1Vb7UWaq+PwMuMfi0GU0yKrrAYy+bz1T98
	 5mIcLIfcMvL7k03zDIotCo0lCN4K7pjwbc1gNkEEykZOS9u0rueO3t6XZZg/6b7ZKQMhu
	 /vvCA4FZzQQ+3mH2Ocgig1iq34rSls/JJQPJhf9e7BEOXqGrKOchj1DSzHOa9K61wNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915707;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w1R79mbNJwRFSf0RSabnjA5vh8cvLjMQZS2qIGVALnU=;
	b=QsAQt+oQ6QkqhY54HpPkGFpttUHPptwuAFSFbszcjhRKZsvWbyhypJ2CThsMXxPBEjG3
	 YJV+dauJCUvWgbR4PJ228cEIJAifAhkI6vluThFFPul3ZniyZY0KUjkeCpo1i25KM0XSO
	 IdekzbpQ8BajxaclYU64MTXCOhtnEFMShYgV8zIr0Y3QHhKre8S3Hf0a3dHylkStIrk9w
	 Kl8kEzOuf86nPlD94icH308BqJ83qdFRenRYWdPJr9IbfuAnBMzavoi67KEnuWIpWtca4
	 gS4kzd5a84w/886cRoVBs7bz3gpVCF3Wre1H0OBJbm1gTpZH7sIO3aKRRN7CO1v5Lwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yYB8znML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96844606A32D;
	Thu, 10 Dec 2026 15:15:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yYB8znML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED62E1F00A07;
	Thu, 10 Dec 2026 15:15:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915707;
	bh=w1R79mbNJwRFSf0RSabnjA5vh8cvLjMQZS2qIGVALnU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yYB8znMLk/bOYbIuvW22WtdRFAR1Hek9L6cVK2uG+5I1bmjeV5YnFuC7Mhz8OrMy4
	 tBwKNXTRuBaQgOFsB9521laDDuXqKmxoV0okXowikC43TtVEyLBhA7St0c+bKslV0V
	 BdkwfdUq1k0KszCRueZMD91rQSEUJo61EMnHinww=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	SeungJong Ha <engineer.jjhama@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 127/502] net: release netpoll dev_lock when NETDEV_PRE_UP vetoes an open
Date: Thu, 10 Dec 2026 14:34:35 +0100
Message-ID: <20261210134026.571701397@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -1507,8 +1507,10 @@ static int __dev_open(struct net_device
 
 	ret = call_netdevice_notifiers_extack(NETDEV_PRE_UP, dev, extack);
 	ret = notifier_to_errno(ret);
-	if (ret)
+	if (ret) {
+		netpoll_poll_enable(dev);
 		return ret;
+	}
 
 	set_bit(__LINK_STATE_START, &dev->state);
 


