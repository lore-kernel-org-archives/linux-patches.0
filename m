Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444053;
	b=PmzV/v0VkAQKSacAK3CKmyOqKiGgejJzvsqV4PWSgRP6J3FuW26GKnZtmfZxZ1vb4l8s
	 Z34r71efaBoc0o5ini3gzgG3pU4ji2Jfa3m65k5EMrZfGLhbNRXBzk+vKGBS0Jb7QbIRz
	 bZz6BCLnM/fvPwvymm9e8CWJeD0EmdMZsEJkgJdZ9ChI4sRC97jmpsclxMzLXDCqU7SvE
	 FmnXByZgR+DVPqscLvZLgg9n7AcsxWuh7835TuX3xBNSjmTpyzRimkyMSxkHuchp3WMd8
	 +RgCrihnlg3+mYLNE5qoMZdvStWVurErUWCdJspj0z8ykCJp2zIXZMOlHnw68FZP8TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444053;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+IvUVdUZX21Zxl9ddIpU/R/pWdJ4T5Pa4g3iyD1+Spw=;
	b=SnrWR4y0eSgs9qRf3P1BG4Q8IbxZSOMdT5yak7jK39hdDHdJnhwbMjLgQCSL/ZYd7Kjs
	 htdugG2bplDi61GUg8drtoAHM3C63Al39RMhrt5sdP1gA/mxeUsotQqdfiC7em8BH9smB
	 w1lFIYgBwI4J4FVzMMCPHzHc6mcoYc4pzD6PxuzNdx8WkytfBxFS4/YKdkurMmSdB+LjZ
	 wpPicd6sTNcFOw48oz4NobwUF2rny9AH2/eULis/trcVRwGYbH0gqgFJendFXHyIP6j37
	 FhKZuXS+xRvyosm/RnKR0Rz7CKdFI6NC0EwqEErMiNlfyYJ6WS3Tn0qLYYVgClmPeSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMngbg73;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF99606A331;
	Wed, 16 Dec 2026 18:00:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yMngbg73
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E69881F01562;
	Wed, 16 Dec 2026 18:00:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444053;
	bh=+IvUVdUZX21Zxl9ddIpU/R/pWdJ4T5Pa4g3iyD1+Spw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yMngbg739MguuweWlIUe0m8lVMZkNz7BBEgckRN4dfMjNtS6q/RQgYvNmy4jL1NuC
	 +ZT/ar2KxxSZqvF5gX3ESOD1yQqkxt10Fp+TufaB8V/h+7+5PoC1wSn6T8W0cimfO7
	 /8VG27x6M21w/BZSZoN++ccXWpOwD4Gk2eOo0RqI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.6 604/631] wifi: mac80211: handle failure to re-add interface on address change
Date: Wed, 16 Dec 2026 15:53:00 +0100
Message-ID: <20261216145310.298260579@linuxfoundation.org>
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

From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>

commit ce5d626e5dbd7bce8cf817d68c2213fee894bf71 upstream.

Changing the MAC address of a running station interface makes mac80211
remove the interface from the driver and add it back with the new
address.  The code assumes that adding it back cannot fail and only warns
if it does, which is not true: drivers may legitimately refuse to add the
interface, for example a USB driver that has concluded its device has
disappeared.  rt2x00 returns -ENODEV from ->add_interface() once it has
seen too many consecutive -EPROTO errors and marked the device as gone,
which produces

  WARNING: net/mac80211/iface.c:306 at ieee80211_change_mac

and, worse, the address change still returns success to userspace even
though the interface is now running but no longer present in the driver.
Any further address change then attempts to remove the interface from the
driver again and trips the check_sdata_in_driver() warning.

Handle the error properly: keep the remove/add sequence, but propagate
the driver's error to userspace instead of warning about it, restore the
previous address so that the failed change is not visible to userspace,
and reject further address changes on an interface that the driver no
longer knows about.

Fixes: 3c06e91b40db6 ("wifi: mac80211: Support POWERED_ADDR_CHANGE feature")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
Link: https://patch.msgid.link/20261121170346.12440-1-25031212351@stu.xidian.edu.cn
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac80211/iface.c |   40 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 36 insertions(+), 4 deletions(-)

--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -266,6 +266,7 @@ static int _ieee80211_change_mac(struct
 	struct sockaddr *sa = addr;
 	bool check_dup = true;
 	bool live = false;
+	u8 old_addr[ETH_ALEN];
 	int ret;
 
 	if (ieee80211_sdata_running(sdata)) {
@@ -273,6 +274,15 @@ static int _ieee80211_change_mac(struct
 		if (ret)
 			return ret;
 
+		/*
+		 * The driver may have refused to add the interface back
+		 * after a previous address change, e.g. because the device
+		 * disappeared. In that case the interface is not in the
+		 * driver, so don't try to remove/add it again.
+		 */
+		if (!(sdata->flags & IEEE80211_SDATA_IN_DRIVER))
+			return -ENODEV;
+
 		live = true;
 	}
 
@@ -284,8 +294,10 @@ static int _ieee80211_change_mac(struct
 	if (ret)
 		return ret;
 
-	if (live)
+	if (live) {
+		ether_addr_copy(old_addr, sdata->dev->dev_addr);
 		drv_remove_interface(local, sdata);
+	}
 	ret = eth_mac_addr(sdata->dev, sa);
 
 	if (ret == 0) {
@@ -294,10 +306,30 @@ static int _ieee80211_change_mac(struct
 	}
 
 	/* Regardless of eth_mac_addr() return we still want to add the
-	 * interface back. This should not fail...
+	 * interface back, but the driver may refuse, e.g. if the device
+	 * disappeared in the meantime.
 	 */
-	if (live)
-		WARN_ON(drv_add_interface(local, sdata));
+	if (live) {
+		int err = drv_add_interface(local, sdata);
+
+		if (err && !ret) {
+			struct sockaddr old_sa = {
+				.sa_family = sdata->dev->type,
+			};
+
+			/*
+			 * Undo the address update, the change didn't happen.
+			 * This also makes sure that a retry with the same
+			 * address reaches us again instead of being filtered
+			 * out by netif_set_mac_address().
+			 */
+			ether_addr_copy(old_sa.sa_data, old_addr);
+			eth_mac_addr(sdata->dev, &old_sa);
+			memcpy(sdata->vif.addr, old_addr, ETH_ALEN);
+			ether_addr_copy(sdata->vif.bss_conf.addr, old_addr);
+			ret = err;
+		}
+	}
 
 	return ret;
 }


