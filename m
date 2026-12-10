Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912276;
	b=paPcEvnYXciwoJdMdJH1fs4UPcHz+2gqXm2ziRkJdmQYKJdA2t+J6w0Ih4QOcY6bty8n
	 S3nNuxO2w29ijNfAeiqh/WBWKQ8RvfBA28fH21bk5ELFDM83DcFDEz2+e/YQpFuFrKFIs
	 guYw0w+8FQIxucOttnSADVdab73j5bYTkhV6/qdb3hw93nwO8HxqgbbPvh1gzePyOTqte
	 960xQySeVA+GQcNYbxSOgpudjjatHGd+/36J9BpeEiuLE8i0SN2fuV57WXgpmnsHHcga+
	 XpzcLfqMSss1EmqcFJuRM1QUmcyGHl2FL0yUzrsq2zVeU3sBuKQtXXReihGap+9x5kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912276;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Mcy1jVEeXnWFGzZv+yrxQdAk69kFJR5ez0fxx+kSMWs=;
	b=ASLhNonb3l2ezeyCG/2mcfSVEmMbre90uoSdQUkfpHw3Ja/jURwf/cTm9G0FjSnIGBV/
	 VT36RFPRhMrVkvY9lQOMgo8rSN40xfuyogv/wLsEu3qsBYTROOXHRGcZJPn7qACeKdSF0
	 pDrPr9hHqPUt5EERtri01KpyqzIHNo01bHZZprijoyzogdTK2l9m6fjjpX2c2tXk84PAW
	 78rtM8wNqaOxPfUNKHEqJq1gSJuMltZ2TuhEWgIkTX+bZde3ItBs6WYR6MyDZjM0A178j
	 sZS6gix7cM+im6AW0XUrs8q2gOh/M+1s/v3T2Dh846xVJSZ2o9gsYy6abtyaBzfI+JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUvq4pz0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EAF606A31D;
	Thu, 10 Dec 2026 14:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUvq4pz0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B5C151F00936;
	Thu, 10 Dec 2026 14:17:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912276;
	bh=Mcy1jVEeXnWFGzZv+yrxQdAk69kFJR5ez0fxx+kSMWs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VUvq4pz0AU1J718rk+fksD+mxxFZC0h7Kjw+GqCOYY7s529utC5A+BOCIapVbQmM5
	 0Q0hsH8REVXyNaSBEIMZyhWvAFKvRBLPssBxTiENWiq1vxjCZPZkdwD/JeCi5qf4rS
	 Q9Wxb+wHD11+oYK9a6k/IMIqht5OjV6YJ1KLvyls=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexandre Cassen <acassen@corp.free.fr>,
	Yevgeny Kliteynik <kliteyn@nvidia.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 256/588] net/mlx5: HWS, fix action STE double free on rule update
Date: Thu, 10 Dec 2026 14:35:28 +0100
Message-ID: <20261210134038.671809764@linuxfoundation.org>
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

From: Alexandre Cassen <acassen@corp.free.fr>

[ Upstream commit 7903980261cb4e87fdbb8b523a06d98fc0571783 ]

An HWS rule keeps the chunk of its action STEs in rule->action_ste. An
update saves it in rule->old_action_ste and frees it once the new match
STE is written. When the new actions need no action STEs, the rule still
points to that chunk. Its next update or its deletion free it again.

Two rules can then end up with the same action STEs. A packet of one can
get the header rewrite or the meter of the other. The second free can
also dereference an action STE table that the cleanup work has freed.
Neither was observed.

The buddy allocator counts the same segment as free twice. After a few
updates of several rules, it finds no segment where it counts one:

  ICM Buddy: failed finding free mem for order 0
  WARNING: drivers/net/ethernet/mellanox/mlx5/core/steering/hws/buddy.c:93 at mlx5hws_buddy_alloc_mem+0x11a/0x140 [mlx5_core], CPU#34: tc/449154
  Call Trace:
   <TASK>
   hws_pool_buddy_db_get_chunk+0x25/0x50 [mlx5_core]
   mlx5hws_pool_chunk_alloc+0x30/0x80 [mlx5_core]
   mlx5hws_action_ste_chunk_alloc+0x85/0x480 [mlx5_core]
   hws_rule_create_hws+0x860/0x9c0 [mlx5_core]
   mlx5hws_rule_action_update+0x81/0x140 [mlx5_core]
   mlx5hws_bwc_rule_action_update+0x10d/0x200 [mlx5_core]
   mlx5_cmd_hws_update_fte+0xb0/0x140 [mlx5_core]
   del_hw_fte+0x1b2/0x390 [mlx5_core]
   mlx5_del_flow_rules+0x10f/0x270 [mlx5_core]
   __mlx5_eswitch_del_rule+0x5c/0x1b0 [mlx5_core]
   mlx5_eswitch_del_offloaded_rule+0x10/0x20 [mlx5_core]
   mlx5e_tc_rule_unoffload+0x4b/0x100 [mlx5_core]
   mlx5e_tc_unoffload_fdb_rules+0x35/0x80 [mlx5_core]
   mlx5e_tc_del_fdb_flow+0x2ca/0x310 [mlx5_core]
   mlx5e_tc_del_flow+0x63/0x610 [mlx5_core]
   mlx5e_flow_put+0x3a/0x80 [mlx5_core]
   mlx5e_delete_flower+0x29b/0x460 [mlx5_core]
   mlx5e_setup_tc_cls_flower+0x7d/0x90 [mlx5_core]
   mlx5e_setup_tc_block_cb+0x58/0x90 [mlx5_core]
   tc_setup_cb_destroy+0xcc/0x1b0
   fl_hw_destroy_filter+0xa1/0xe0 [cls_flower]
   fl_change+0x1bf1/0x20a9 [cls_flower]
   tc_new_tfilter+0x432/0xea0
   rtnetlink_rcv_msg+0x384/0x460
   netlink_rcv_skb+0x61/0x120
   rtnetlink_rcv+0x15/0x30
   netlink_unicast+0x2a1/0x3d0
   netlink_sendmsg+0x237/0x490
   ____sys_sendmsg+0x32d/0x350
   ___sys_sendmsg+0xaf/0x110
   __sys_sendmsg+0x93/0x100
   __x64_sys_sendmsg+0x1d/0x30
   x64_sys_call+0x821/0x23d0
   do_syscall_64+0xbd/0x570
   </TASK>

The pool then holds more free elements than its size at close:

  mlx5_core 0000:31:00.0: mlx5hws_pool_destroy:386:(pid 448599): Attempting to destroy non-empty pool

Forget the chunk in rule->action_ste once it is saved, as the update
flow did with the action STE index before the commit below.

Triggered during an endurance test of a 5G UPF code, on flower rules
that lose their police action in place. The reproduction below gives
the trace above on a ConnectX-7 with firmware 28.48.1000. It only
uses tc and devlink, with no kernel change. DEV is the uplink
representor and PCI its devlink handle:

  r() { for i in $(seq 128); do echo "filter $1 dev $DEV ingress prio 1 handle $i protocol ip flower skip_sw dst_ip 10.0.0.$i $2"; done | tc -b -; }
  BIG="action pedit ex munge ip ttl set 63 pipe action csum ip pipe action police rate 1mbit burst 32k conform-exceed drop/pipe action drop"
  devlink dev param set $PCI name flow_steering_mode value hmfs cmode runtime
  devlink dev eswitch set $PCI mode switchdev
  tc qdisc add dev $DEV ingress
  r add "$BIG"
  for n in 1 2 3; do r replace "action drop"; r replace "$BIG"; done
  tc filter del dev $DEV ingress prio 1
  devlink dev eswitch set $PCI mode legacy

With this fix, the reproduction runs clean on the same ConnectX-7.
It was not tested against kernel selftests.

Not addressed here and not triggered: after a successful update,
hws_rule_destroy_failed_hws() can free rule->old_action_ste again. A
failed update can leak it now also when it needs no action STEs.

Fixes: 3fc44ca44d7c ("net/mlx5: HWS, update flow - support through bigger action RTC")
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
Reviewed-by: Yevgeny Kliteynik <kliteyn@nvidia.com>
Link: https://patch.msgid.link/20261123221310.4045513-1-acassen@corp.free.fr
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/mellanox/mlx5/core/steering/hws/rule.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/steering/hws/rule.c b/drivers/net/ethernet/mellanox/mlx5/core/steering/hws/rule.c
index a94f094e72bad..d4dfafb1a4fc1 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/steering/hws/rule.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/steering/hws/rule.c
@@ -243,6 +243,8 @@ static void hws_rule_create_init(struct mlx5hws_rule *rule,
 		 * new action STEs and a corresponding match STE.
 		 */
 		rule->old_action_ste = rule->action_ste;
+		/* The rule may need no action STEs once updated */
+		rule->action_ste.action_tbl = NULL;
 	}
 
 	rule->pending_wqes = 0;
-- 
2.53.0



