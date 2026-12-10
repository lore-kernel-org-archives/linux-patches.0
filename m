Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912161;
	b=wmdmj+utGxK3WwebCnj5oQakt2NjdC2JEdta+NcDCdm0teSbiwL0MWCdXldhKNjY6YEw
	 0XOvWPoz3HFxFPoDX+BsIvhzpHQGCTR/l8IzGplA+k6U8f+eIBvmXoC0BhyuCQROKhLkv
	 H6SwTk2dzgi3ngftHOWcE3+UyDflUWwh7QmdByuuhdonnXQQHHUI3YxepsjS+S7hlT5q0
	 Wth5c0+Y2h8JbMndFpLZmaIciz7QS72EzUJDny54bBVfjHAUwbO0DdDapFiNCLdAt2KQm
	 lSecs+YCYxeU3K38ZtaQpRjDNpayYiKGhWCS5mdmh6LA15fec/YslJjTMbVdCUD4zEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X/BBZzKBHCFs2Y5HGBUnKvArEb5QSBFtOigbigVvIwA=;
	b=nN2Vwxx3q65fEa3qhOLxAxjfe9V9u/WN/4FJkJYXmmCXbWXKG432SSMBXYorl2yQSc1Y
	 mEeq56yk/1s7nncmmoZnCJf1EIqmu9AvxA/ikqPIQwaEhmzWqXfQq+ZyKoG/4fg9si0O0
	 v/YgAbSl0mzeW3Naxviw9lT0Ozo/PZ818zU7zbFcDOW80oRWKFro+F35YmU649uS4oGaJ
	 XgxpSDJg7WGJuq8U0sMmRf7HA27QvJdGtMBRx9WtWP4yAibLSYtH5DiQN81MofDCScATk
	 P8S34urhKrvhp0YO17zjVb87pAXhEOeXXnOB2xjGoCgEU5AAznuCxsk62Fs9V0Y4mJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YUIF4aJk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C638B606A325;
	Thu, 10 Dec 2026 14:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YUIF4aJk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 252E41F0092B;
	Thu, 10 Dec 2026 14:16:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912161;
	bh=X/BBZzKBHCFs2Y5HGBUnKvArEb5QSBFtOigbigVvIwA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YUIF4aJkCbb6dmH4nDq8xt9tS9fwZfhpV7fyqVvgAkNGsdH5hzdPtue+pWpS7xIGo
	 x0TDaFuQAKKsGmbw4u9FF6JpeZDZYr1b9PF+Iqn6Ou2RGLWjE1+XYk7xbA31cDKuVt
	 WnjLpyFIpYCj40Fd3zpgEnmw2DG1AEKY1U+9jfzY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hangbin Liu <liuhangbin@kylinos.cn>,
	Wenbo Sun <sunwenbo@cmss.chinamobile.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 215/588] ipvlan: update port flags only after ipvlan_set_port_mode() succeeds
Date: Thu, 10 Dec 2026 14:34:47 +0100
Message-ID: <20261210134037.641358531@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Wenbo Sun <sunwenbo@cmss.chinamobile.com>

[ Upstream commit 2dc773eeace2600d16e788d788e9e3b5e5b39cef ]

In ipvlan_link_new(), port->flags is updated before calling
ipvlan_set_port_mode(). If ipvlan_set_port_mode() fails (for example,
when switching to L3S mode without CONFIG_IPVLAN_L3S), error unwinding
calls unregister_netdevice(dev) via unlink_netdev.

While unregister_netdevice(dev) destroys the port when creating the
first ipvlan device on a lower interface, struct ipvl_port is shared
across all ipvlan interfaces on the same lower device (tracked via
port->count). If another ipvlan interface already exists,
unregister_netdevice(dev) only drops the extra reference and leaves the
shared port alive with the updated port->flags, unintentionally altering
the flags of existing ipvlan interfaces.

Defer updating port->flags until after ipvlan_set_port_mode() succeeds
so that a failure inside ipvlan_link_new() does not modify port->flags,
matching ipvlan_nl_changelink(). Note that failures occurring in
rtnl_newlink_create() after ops->newlink() returns 0 (such as
do_set_master()) roll back via ops->dellink() (which shares the normal
RTM_DELLINK path and does not revert shared port->mode or port->flags)
and are outside the scope of ipvlan_link_new().

This issue was identified with the assistance of an LLM-based code
review tool, confirmed in a User-Mode Linux (UML) environment by
creating a second ipvlan interface that fails in ipvlan_set_port_mode(),
and verified in UML that the existing interface's port flags remain
unchanged upon failure inside ipvlan_link_new().

Fixes: a190d04db937 ("ipvlan: introduce 'private' attribute for all existing modes.")
Reviewed-by: Hangbin Liu <liuhangbin@kylinos.cn>
Signed-off-by: Wenbo Sun <sunwenbo@cmss.chinamobile.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261120032438.18789-1-sunwenbo@cmss.chinamobile.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ipvlan/ipvlan_main.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/ipvlan/ipvlan_main.c b/drivers/net/ipvlan/ipvlan_main.c
index ac1387a071e94..0763f0dda9699 100644
--- a/drivers/net/ipvlan/ipvlan_main.c
+++ b/drivers/net/ipvlan/ipvlan_main.c
@@ -663,12 +663,6 @@ int ipvlan_link_new(struct net_device *dev, struct rtnl_newlink_params *params,
 	if (err)
 		goto remove_ida;
 
-	/* Flags are per port and latest update overrides. User has
-	 * to be consistent in setting it just like the mode attribute.
-	 */
-	if (data && data[IFLA_IPVLAN_FLAGS])
-		port->flags = nla_get_u16(data[IFLA_IPVLAN_FLAGS]);
-
 	if (data && data[IFLA_IPVLAN_MODE])
 		mode = nla_get_u16(data[IFLA_IPVLAN_MODE]);
 
@@ -676,6 +670,12 @@ int ipvlan_link_new(struct net_device *dev, struct rtnl_newlink_params *params,
 	if (err)
 		goto unlink_netdev;
 
+	/* Flags are per port and latest update overrides. User has
+	 * to be consistent in setting it just like the mode attribute.
+	 */
+	if (data && data[IFLA_IPVLAN_FLAGS])
+		port->flags = nla_get_u16(data[IFLA_IPVLAN_FLAGS]);
+
 	mutex_lock(&port->pnodes_lock);
 	list_add_tail_rcu(&ipvlan->pnode, &port->ipvlans);
 	mutex_unlock(&port->pnodes_lock);
-- 
2.53.0



