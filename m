Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915395;
	b=WxZ53kVilumC7S7hvy40WLPWP9I7z/44w4rE/muvAkmEQL7v5XtYzCOETS/ZQbTbXbei
	 hhPg+YXKH+cuqRVlePE2HcnKJH3amAQxoXZ0QpEogGfcGr1x1tbYv5J8Fj6nNJsoqD5Q5
	 nYoVQbNPPBzG6C1xH9gnZfbA3ur5xXNzmKvq3Fm9hkgEc+XNtfP9Zoty4V+l0N3dzgQmT
	 Pl0S0qZqkdSpQEwc6qjXWkZo7phdl8DwW6DN4V+rM+/yk7f4Lgmwn1XF0huegYdeaoRPm
	 vbieMayHR9OT+X6TBgQMZJ1hld43wv3c4PLK3xqcgT+R6n8Vqe8DySdwfUJnmJj0EDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915395;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iQZ2pyPYLgG1Y0ocqOjvVhs85K1Ra5t5h7thF3zYMFU=;
	b=uyHLbM9MfBYlqqXVw+oRfbw3z3Db9Noe0qWNmyRQBbbNhW57hQB6eZMHI5+OrKkeOkz6
	 q7hdbfBmM/l0wyS3Dv8ouuZT9hLsDlrbkAsrMNIZtnhgxm9mR/CnmxgMbmhW/ycywXdJJ
	 qLTf/6qlSJldBq1OgadsXT+2I+i4by3U4oJp5iuCOaI5iDK4huhET6kbFxeKOTQVCkdSB
	 0P/ketQ6kuTRZFHGG+beOs5zp0T0smDn+BcUNxYvs1Ym2skkf1XtXOB2zy8aTIOhfdREd
	 J8eCrZzLAfjGUuhaUSZ075ikLaFLeYyrx2cDai/H+nIsQFW9+lEQ5xR5olTbM+Vw6AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ufcnhEFP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62DAC606A31D;
	Thu, 10 Dec 2026 15:09:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ufcnhEFP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B584B1F0092B;
	Thu, 10 Dec 2026 15:09:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915395;
	bh=iQZ2pyPYLgG1Y0ocqOjvVhs85K1Ra5t5h7thF3zYMFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ufcnhEFPyJ99yvnJuPtBG8cTFDtiwjoyQUF6DmfRqn2lkTh1zkYs02mv9T0iMVOI0
	 2kNtlZ2XAW/r13hFNvQN4B6FHZQkRZwVqT7meOEn6gbRLaBrBGhiGHF0GS6wEDN1mi
	 IhlCRZZoB8/08DJdGQFce9YQC2TgFO1qByuUv4Vo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+f2fbf7478a35a94c8b7c@syzkaller.appspotmail.com,
	Shardul Bankar <shardul.b@mpiricsoftware.com>,
	"Jason A. Donenfeld" <Jason@zx2c4.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 008/502] wireguard: device: use exit_rtnl callback instead of manual rtnl_lock in pre_exit
Date: Thu, 10 Dec 2026 14:32:36 +0100
Message-ID: <20261210134023.335441706@linuxfoundation.org>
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

From: Shardul Bankar <shardul.b@mpiricsoftware.com>

commit 60a25ef8dacb3566b1a8c4de00572a498e2a3bf9 upstream.

wg_netns_pre_exit() manually acquires rtnl_lock() inside the
pernet .pre_exit callback.  This causes a hung task when another
thread holds rtnl_mutex - the cleanup_net workqueue (or the
setup_net failure rollback path) blocks indefinitely in
wg_netns_pre_exit() waiting to acquire the lock.

Convert to .exit_rtnl, introduced in commit 7a60d91c690b ("net:
Add ->exit_rtnl() hook to struct pernet_operations."), where the
framework already holds RTNL and batches all callbacks under a
single rtnl_lock()/rtnl_unlock() pair, eliminating the contention
window.

The rcu_assign_pointer(wg->creating_net, NULL) is safe to move
from .pre_exit to .exit_rtnl (which runs after synchronize_rcu())
because all RCU readers of creating_net either use maybe_get_net()
- which returns NULL for a dying namespace with zero refcount - or
access net->user_ns which remains valid throughout the entire
ops_undo_list sequence.

Reported-by: syzbot+f2fbf7478a35a94c8b7c@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?id=cb64c22a492202ca929e18262fdb8cb89e635c70
Signed-off-by: Shardul Bankar <shardul.b@mpiricsoftware.com>
[ Jason: added __net_exit and __read_mostly annotations that were missing. ]
Fixes: 900575aa33a3 ("wireguard: device: avoid circular netns references")
Cc: stable@vger.kernel.org
Signed-off-by: Jason A. Donenfeld <Jason@zx2c4.com>
Link: https://patch.msgid.link/20260414153944.2742252-5-Jason@zx2c4.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.6.y: use the existing exit_batch_rtnl hook ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireguard/device.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wireguard/device.c b/drivers/net/wireguard/device.c
index deb9636b0ecf8..8e259385258d6 100644
--- a/drivers/net/wireguard/device.c
+++ b/drivers/net/wireguard/device.c
@@ -413,12 +413,11 @@ static struct rtnl_link_ops link_ops __read_mostly = {
 	.newlink		= wg_newlink,
 };
 
-static void wg_netns_pre_exit(struct net *net)
+static void __net_exit wg_netns_exit_rtnl(struct net *net)
 {
 	struct wg_device *wg;
 	struct wg_peer *peer;
 
-	rtnl_lock();
 	list_for_each_entry(wg, &device_list, device_list) {
 		if (rcu_access_pointer(wg->creating_net) == net) {
 			pr_debug("%s: Creating namespace exiting\n", wg->dev->name);
@@ -431,11 +430,19 @@ static void wg_netns_pre_exit(struct net *net)
 			mutex_unlock(&wg->device_update_lock);
 		}
 	}
-	rtnl_unlock();
 }
 
-static struct pernet_operations pernet_ops = {
-	.pre_exit = wg_netns_pre_exit
+static void __net_exit wg_netns_exit_batch_rtnl(struct list_head *net_exit_list,
+						struct list_head *dev_kill_list)
+{
+	struct net *net;
+
+	list_for_each_entry(net, net_exit_list, exit_list)
+		wg_netns_exit_rtnl(net);
+}
+
+static struct pernet_operations pernet_ops __read_mostly = {
+	.exit_batch_rtnl = wg_netns_exit_batch_rtnl
 };
 
 int __init wg_device_init(void)
-- 
2.53.0



