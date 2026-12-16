Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439785;
	b=kHm29qKVzwUxanIBe/LhVix/kInHU/J2Ilqzlhe0IDXNohRs1oIQmsQ3hRh4KWy6DW0O
	 s3IS/3WrwjFl4xS6BVjSIHENbrRQA41HxUUcDJeLFTupl6oN9SlG9CmM4Tnmi1XKEQvle
	 faj7LehXpG4wee2hVE9Dh9upCdU3G2f22dI3nljGgvF0djD+JCnbVK7W7CJQjQzKmw4GG
	 Yhr/qahVUmmn+yybckdRy0qahWzJCN8UAaTuafNnImh4NGzT6IfP68F8VgeJaUhS70KjZ
	 TACPSiPT+Z7ukWLhX9QgUi6fNXMFj2ggEkvPSQo9FTlK2f4GbxkAGElRNooz/aRLVbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nKLLuSdH2VCZgePFdWB8P7oGEvEmFieCN6HLw2udY84=;
	b=RQh2WooPr2J2F4U4H+hpQxrk8Bx3KdscmWv/FWImM70BJDygKOHlEXM7KPqhhaKMql+A
	 GHWPWSkVLjkvJOB41iRNisNX1hQhc/pqPN/C2tQy6MhY08HqZPMPK+Qwa1jNOgajwrnVy
	 PuSJ9c2Nauyqy3svDiWk71yyukRAk0iUTOBS1w3NQUi3qcz2WLphNjYxI0JFQdsezYJCY
	 4sYdNOfCXo9OFVJxlq+lG9rrssMFyNWS/WcfmQoODH2SFBt8oIppV94abdxSbMWQ+PyCX
	 h812WGK0uv1cgusI9+3f1RU4x5Xjhc1A6cji9nNdhS0M83DuLgDF3GVwzVs6Jb/MZrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D6IXF3lb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AE29606A320;
	Wed, 16 Dec 2026 16:49:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D6IXF3lb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D85A41F01565;
	Wed, 16 Dec 2026 16:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439785;
	bh=nKLLuSdH2VCZgePFdWB8P7oGEvEmFieCN6HLw2udY84=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D6IXF3lbLVQHsRLYF9kA+3JhBwOxVs+wEpAhEJeDtZUSoNA5dvuEXWDGgOqMYZ4mI
	 /PAkeQo+djZDYyj5U1Dn1uhiUs89U2oUyfHN+GRUHiRbGVvdynpf2Ktv7SIY3q+0sC
	 ieBnvIdi+wUGSW2IfdnJJy0yz85/UdsmrfUYSF7s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>,
	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.18 820/986] wifi: mac80211: handle failure to re-add interface on address change
Date: Wed, 16 Dec 2026 15:51:19 +0100
Message-ID: <20261216145348.576166884@linuxfoundation.org>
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
@@ -272,6 +272,7 @@ static int _ieee80211_change_mac(struct
 	struct sockaddr *sa = addr;
 	bool check_dup = true;
 	bool live = false;
+	u8 old_addr[ETH_ALEN];
 	int ret;
 
 	if (ieee80211_sdata_running(sdata)) {
@@ -279,6 +280,15 @@ static int _ieee80211_change_mac(struct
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
 
@@ -290,8 +300,10 @@ static int _ieee80211_change_mac(struct
 	if (ret)
 		return ret;
 
-	if (live)
+	if (live) {
+		ether_addr_copy(old_addr, sdata->dev->dev_addr);
 		drv_remove_interface(local, sdata);
+	}
 	ret = eth_mac_addr(sdata->dev, sa);
 
 	if (ret == 0) {
@@ -300,10 +312,30 @@ static int _ieee80211_change_mac(struct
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


