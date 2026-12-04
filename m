Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389591;
	b=Q+lrkhm2Xl75KvXaDV6DEBpL1a2xL+u1AWTb7Jz0bm/MFxnpjPBTKS2sCw5je3v9ZJpe
	 8TKUcqtL1yDC5fAWOq1hvIAHvJNupbRjT2+cVKGtwojdrYgYk1HIHlemGJQSZ+TGj13yH
	 JznF4GiTttq7kqMSvlgjehZyZJCLIKkbBQFAGwdrc5WZvATm3djF/tDMAnW1N641CYXbC
	 XVZBDqtTPUoIHbs3oB8gJS44JN0nSr3o53d8TdOnRciUGuRNvkIYuXEqwdEKnwB3rmrdA
	 m6MTyesKAyGn09I74Es0JyWTI00uZ5fNVVfRRh/VMau+df/GZhBH8ZUkHJO6Un98icA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9UE29fH2ON59ZB8RDSL8C3ZFprSPf5M8P91JsA5Q5Ug=;
	b=KmEX43823C8pOISgVRLzZ/4qdqmNHgzjqJ7Y9pvQxi7m/2mSD+sQo4ChbVKhrmeYu7ki
	 lIz+e75rwWtDnlV297eawcluZNBKpynCMak4weeI5i8PnQSBldoo5Oo1A1/tDxr3Ghy2m
	 VuKK31kS6dAYQqJXYLTwVDVCwEL8dVd9cjMZf8+3Jkc6WTibUCVhAXnsaNmhJWbPvFs83
	 QiVR+wr56ME3oG2rl1wEkV4o+s8NNdz9MW61626CuofOlC+ZOV+xpoLpG4+MKUhLpGPL/
	 tm3wh5KDzySamJOOx2ign5O3Ru/PEclubLS1aeNDu2DDZKTbfF2zoScTWQnBaXoxssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrUebzpe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35713606A322;
	Fri,  4 Dec 2026 13:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wrUebzpe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F22E1F000C2;
	Fri,  4 Dec 2026 13:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389591;
	bh=9UE29fH2ON59ZB8RDSL8C3ZFprSPf5M8P91JsA5Q5Ug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wrUebzpe9FXcqAeWKGKNXLXabBzeh/2GrXxZp1/ieXgZ+GZVZKiV+y6lFhVyR/fLy
	 KAb5CzBZwGHufZJlEUY25lP1NqgPxfiIasIfRTD+NWCcYUIM2CNhGGSb4HMd1FTsLq
	 2ZdXcDblmB7cUguJ0scgyzxp3eBrQUiVWvqqdCRc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Joel Fernandes <jfern@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 1051/1059] rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()
Date: Fri,  4 Dec 2026 19:09:42 +0900
Message-ID: <20261204100711.186983968@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Nathan Chancellor <nathan@kernel.org>

commit c3f98ff6309a29979e1867bc3c9d4172755ca122 upstream.

After a recent improvement in clang to warn on unsequenced accesses to
volatile variables [1], an instance appears in show_rcu_nocb_state(),
which can break the build with CONFIG_WERROR=y / W=e:

  In file included from kernel/rcu/tree.c:5123:
  kernel/rcu/tree_nocb.h:1651:3: error: unsequenced accesses to volatile qualified 'jiffies' [-Werror,-Wunsequenced]
   1650 |                 jiffies - rdp->nocb_bypass_first,
        |                 ~~~~~~~
   1651 |                 jiffies - rdp->nocb_nobypass_last,
        |                 ^

Per C11 5.1.2.3.2, accessing a volatile object is a side effect. Per C11
6.5.2, unsequenced side effects on the same scalar object are undefined
behavior. Per C11 6.5.2.2.10/12, the evaluation of arguments in a
function call is indeterminately sequenced, meaning any side effects in
the arguments are unsequenced.

Add a local variable to hold the value of jiffies before the function
call so that there are no unsequenced side effects, clearing up the
warning.

Cc: stable@vger.kernel.org
Fixes: f7a81b12d6af ("rcu/nocb: Print no-CBs diagnostics when rcutorture writer unduly delayed")
Closes: https://github.com/ClangBuiltLinux/linux/issues/2192
Link: https://github.com/llvm/llvm-project/commit/955715460eaf9188c241c74750637fc82dfcc423 [1]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Reviewed-by: Joel Fernandes <jfern@kernel.org>
Signed-off-by: Joel Fernandes <jfern@kernel.org>
[nathan: Fix conflicts]
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/rcu/tree_nocb.h | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/kernel/rcu/tree_nocb.h b/kernel/rcu/tree_nocb.h
index a22988233b1d0..86b6906787c0d 100644
--- a/kernel/rcu/tree_nocb.h
+++ b/kernel/rcu/tree_nocb.h
@@ -1448,6 +1448,7 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 	struct rcu_segcblist *rsclp = &rdp->cblist;
 	bool waslocked;
 	bool wassleep;
+	unsigned long j;
 
 	if (rdp->nocb_gp_rdp == rdp)
 		show_rcu_nocb_gp_state(rdp);
@@ -1459,6 +1460,7 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 
 	sprintf(bufw, "%ld", rsclp->gp_seq[RCU_WAIT_TAIL]);
 	sprintf(bufr, "%ld", rsclp->gp_seq[RCU_NEXT_READY_TAIL]);
+	j = jiffies;
 	pr_info("   CB %d^%d->%d %c%c%c%c%c F%ld L%ld C%d %c%c%s%c%s%c%c q%ld %c CPU %d%s\n",
 		rdp->cpu, rdp->nocb_gp_rdp->cpu,
 		nocb_next_rdp ? nocb_next_rdp->cpu : -1,
@@ -1467,8 +1469,8 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 		"lL"[raw_spin_is_locked(&rdp->nocb_lock)],
 		"sS"[!!rdp->nocb_cb_sleep],
 		".W"[swait_active(&rdp->nocb_cb_wq)],
-		jiffies - rdp->nocb_bypass_first,
-		jiffies - rdp->nocb_nobypass_last,
+		j - rdp->nocb_bypass_first,
+		j - rdp->nocb_nobypass_last,
 		rdp->nocb_nobypass_count,
 		".D"[rcu_segcblist_ready_cbs(rsclp)],
 		".W"[!rcu_segcblist_segempty(rsclp, RCU_WAIT_TAIL)],
-- 
2.53.0



