Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382577;
	b=y0DXpM4JdtqWIC/vw64QRUNr1oRHinLsYC9jipN2NCCLBrNNcAn7UpWCpRQeOXcg3FUn
	 kMJtTZDGcxg/dGOihUYgYDqteQwPLzPJrAaySC2a7BE1yVjyoC3FUsbfz8L16hOQ0WpTc
	 EcgoMjmwcZLRRfPWj0UsRuS04MmajidthnQ8fBdOc5bMg3mrMTuC8xKz+l4Qv0uDggk0v
	 DEKQA4yDG/yhIO1kEVTLadfOGLICnD+01KDnZtplGxrQpTct5m4UpEb3+ko7Ir4D4ryhX
	 J4UgxDXMmvAe8iezxKWsJNQYpZef3utQQjhZ/0zp8gPZrxhKTOk7dzxW/9qpEc5VxMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382577;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ueXhuod0MjoGPUqzkIU3JTczHzVTFdK5tjCuyutAp80=;
	b=dBDQN4R1X0im1JhkHOo0W9FZ5Z+C9DW1YttPhBMjvultzj3+s1EpD1K6GUMEdAfVUxGM
	 HobEpoPc5idHF4fUI2DvNCzSXjfm8DGUtpvlubiQDu1Ae0kw7w5wJ/h0yB4aWSjTmhmN2
	 GcSVKwEx8dbvguwg6WBcCsdTUWexSXG4O7suICciwDF6Z+spO8O1/YMSLo9PNR65inijW
	 nRv1b7fjN5qFgp4duH5pIBkbo7ovoT3nMZZEa77mnF2IGieYwVXWz1IUCxDqgEqncOiyf
	 Pk1X23XAeSnYllIEnrvqoK8tZArGWkQV5cusBJho5OJKaHS3kQPUOa/vfYYevD/Hk0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lrUEraP1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09281606A680;
	Fri,  4 Dec 2026 11:09:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lrUEraP1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 462271F000C2;
	Fri,  4 Dec 2026 11:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382576;
	bh=ueXhuod0MjoGPUqzkIU3JTczHzVTFdK5tjCuyutAp80=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lrUEraP1Ix8m1NFSsBZr19SW2qO1RAUoV7y55rEKHJS5tcArwPI9h3YGWvpB7N6m0
	 8oTVAFrWpbjD5eEqnp8dGlIYkAcQD4A3o31K0Bp57V+f140V8zkszH0cMDuHqQfDuh
	 ptYnSEmw0L7vm1sdOg4WmWgQLOu4YG607h2gJGug=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Joel Fernandes <jfern@kernel.org>
Subject: [PATCH 6.18 496/703] rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()
Date: Fri,  4 Dec 2026 19:06:35 +0900
Message-ID: <20261204100640.998138241@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/rcu/tree_nocb.h |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/kernel/rcu/tree_nocb.h
+++ b/kernel/rcu/tree_nocb.h
@@ -1541,6 +1541,7 @@ static void show_rcu_nocb_state(struct r
 	struct rcu_segcblist *rsclp = &rdp->cblist;
 	bool waslocked;
 	bool wassleep;
+	unsigned long j;
 
 	if (rdp->nocb_gp_rdp == rdp)
 		show_rcu_nocb_gp_state(rdp);
@@ -1559,6 +1560,7 @@ static void show_rcu_nocb_state(struct r
 		      rsclp->gp_seq[RCU_NEXT_READY_TAIL]);
 	sprintf(bufn, "%ld", rsclp->seglen[RCU_NEXT_TAIL]);
 	sprintf(bufb, "%ld", rcu_cblist_n_cbs(&rdp->nocb_bypass));
+	j = jiffies;
 	pr_info("   CB %d^%d->%d %c%c%c%c%c F%ld L%ld C%d %c%s%c%s%c%s%c%s%c%s q%ld %c CPU %d%s\n",
 		rdp->cpu, rdp->nocb_gp_rdp->cpu,
 		nocb_next_rdp ? nocb_next_rdp->cpu : -1,
@@ -1567,8 +1569,8 @@ static void show_rcu_nocb_state(struct r
 		"lL"[raw_spin_is_locked(&rdp->nocb_lock)],
 		"sS"[!!rdp->nocb_cb_sleep],
 		".W"[swait_active(&rdp->nocb_cb_wq)],
-		jiffies - rdp->nocb_bypass_first,
-		jiffies - rdp->nocb_nobypass_last,
+		j - rdp->nocb_bypass_first,
+		j - rdp->nocb_nobypass_last,
 		rdp->nocb_nobypass_count,
 		".D"[rcu_segcblist_ready_cbs(rsclp)],
 		rcu_segcblist_segempty(rsclp, RCU_DONE_TAIL) ? "" : bufd,


