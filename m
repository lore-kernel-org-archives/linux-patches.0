Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436209;
	b=jUDNGJHMgjU3mDL/8oq7ops4YvfXIcKuQIuGEyfG63UiSYLCXbtREliWKs4bl9XKg3Z9
	 6f3Hq8M2kXm3rKadHqFJrBgCGHZveFN1p46oGC8P9R1sPLBKpTgPSQ5fDAKP8y7C6AYwr
	 piC6tV5r3GILl4sVJKQnEP+13aNRgdwuX0Owgc9xSU0bgID9tWl0W7z1MUbLvBO9o5f3o
	 dotBdAzbR9ybDMHOFjjHXYlB10ELb/5YqszR1jituWCgh/dnaFDvttoCZJCsAVis/wq5M
	 SnNDVMI6Yz87HqEFh23gdrocA/hnQc7nkNj5psGKJCBFYxWR5x50H+kDygk7Mse/NhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436209;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nA8WaTzcfkZO2GXhpy7T5AFYgcEMQ5I3YOZnBZ2R6Ns=;
	b=dRnJUvLRn5qm0PRuKUmkTlyt5j4IuEXqjGMn/d8MPYdr1m/1Ss9BROhFhB7T394LLH+b
	 Zq1ws61yIuhWB2cVgS5ES1MxsEZhj0Sr0HP7IvLL6eKgJs/KLIuLdHn04wICg93iDPAzW
	 c+WvhIFD0UYiutreGmS4qZgkPCyvJpqCQ2ZZ9WgMSWIKHq3QB6a79c2YqxQUNG3fW3BHh
	 x2p11bsL1v5M4pQ2NGF3J4j10G8QBBQUKbyX+9yMXM62fIdkBe8g59znPyeECFInlNWsL
	 EgU13t3L2XzceB8eeskHW88Rt2iioVNPLEvOsBRm4iBrDA+6lujX+u3BaROxEyy8hDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aqqb7IAy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC22C606A324;
	Wed, 16 Dec 2026 15:50:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Aqqb7IAy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 080891F00936;
	Wed, 16 Dec 2026 15:50:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436209;
	bh=nA8WaTzcfkZO2GXhpy7T5AFYgcEMQ5I3YOZnBZ2R6Ns=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Aqqb7IAyiN16GUzNgSPHwS7XQXPeZAEbHqbaPvw3369MHuAroB9+1PwsEWCnpWuit
	 eMiFQaSuOO5ytmL62sENDVx7dPuhWadCXp+z5AO4GVrtVHDWBuj3TYF8OGC/Kr+LlI
	 BVtcK1iLVq4FpnD3u9Zf2lAfXOyQxNnYyEN4/PUM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0973/1124] wifi: nxpwifi: cancel channel switch work on teardown
Date: Wed, 16 Dec 2026 15:51:54 +0100
Message-ID: <20261216145407.168558586@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

commit 4fc2a562f9b0ecdb027ed8a7f5a0bd8932b34a03 upstream.

Stopping an AP while channel-switch work is pending leaves the delayed
work armed, and the callback later runs on an AP that is gone, or on
freed driver state after removal.

Cancel the work when the AP stops, and clear uap_stop_tx, which a
pending switch with block_tx has set. Interface deletion, type changes
and driver removal all stop a running AP first.

Found by code review. Compile-tested with W=1.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/cfg80211.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
@@ -1636,6 +1636,8 @@ static int nxpwifi_cfg80211_stop_ap(stru
 	struct nxpwifi_private *priv = nxpwifi_netdev_get_priv(dev);
 	int ret;
 
+	wiphy_delayed_work_cancel(wiphy, &priv->dfs_chan_sw_work);
+	priv->uap_stop_tx = false;
 	nxpwifi_abort_cac(priv);
 
 	if (nxpwifi_del_mgmt_ies(priv))


