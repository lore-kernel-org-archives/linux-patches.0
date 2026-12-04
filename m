Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386932;
	b=OBwe9vd8hX7BtXqOw16q14nS0NLdwwYLW3kn3aXXvnBLvCUfc4SJW4ubC11Ei8/nauoq
	 wub5DmUXq7SLHo8O7Stob6qdmdC7SPdq9ER2QuWL3CFwkztbNIz/yWQZH08eppO5jb0K9
	 05yJw0fhn49QCO8R+mFtg+SMgvQRoRkLxshYfYhQ7xMHmvegPU8dMi1WWN9iGUPY71vDn
	 7VPqae4YQkRjYPEe83+8ldyrOmHn2bfaDB3a6zbbB68RgKAd73acMr54XlFAB8rxqtFOp
	 RnaVQGnKDpTNF9bsxi5uOHVdLcL+sYqGXWwRdVjS3F8hsIVmESnM67tp4yJtKH9UcCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CX8F9yPgwTvAP2Z3YOXsgUcT8kcgUjnvvaciEQ5AfNc=;
	b=S/yNXnW3Cnt3TzZgr6us7KHLkM+iTzZYv1RZ4x9GomWI7upnVqKj2Czy2zjcfRMZsYfr
	 TOQ4pi9w4BHMLrM4z5xuq9iY4xHX9OK6iPKp3sr7iZ8Af2Ypct7nSRP22tWW8B8XxowCL
	 OjMgtWQJXtaZKEx3qZ9Qwy/PGimPqjkD5jMtXabhgI33sQCBgGMy8Bxx48Rn8JC6AThzy
	 CYq+HEHZAS5ZpSrzoJlgg8AsVRzGq9YI/PrskuKYZzeQoDRuHSmFwA4NF5UfGJrZ8gZA4
	 CKpA1WpmNi6hgeUh5kafNzdcpDrZdAFsYEm0W25jLx6Y5+IcnjvX9RiMwJ9Ho9L9mvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A+M+lBgb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51CE5606A332;
	Fri,  4 Dec 2026 12:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A+M+lBgb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5A6C1F00934;
	Fri,  4 Dec 2026 12:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386931;
	bh=CX8F9yPgwTvAP2Z3YOXsgUcT8kcgUjnvvaciEQ5AfNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A+M+lBgb4Clz9zfMRsuLqc0YiBCuMgOVOT0Bgaz1e2sdKNHMuUZa+qW7zXaL1S7J9
	 LkS0tB+FPoBy7Obfp16PivgR8VthofQUvZM9HI2AVXnhwnyHd6elSQTIuv9MMxrHEA
	 bo4rr3ruszPTRcp/9JNZo1R5b7UlhRB7ENTlHacI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nathan Chancellor <nathan@kernel.org>,
	Joel Fernandes <jfern@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1162/1167] rcu/nocb: Avoid unsequenced accesses to jiffies in show_rcu_nocb_state()
Date: Fri,  4 Dec 2026 19:09:49 +0900
Message-ID: <20261204100732.455830193@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 4d961a4204396..5f4f5331b7d74 100644
--- a/kernel/rcu/tree_nocb.h
+++ b/kernel/rcu/tree_nocb.h
@@ -1621,6 +1621,7 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 	struct rcu_segcblist *rsclp = &rdp->cblist;
 	bool waslocked;
 	bool wassleep;
+	unsigned long j;
 
 	if (rdp->nocb_gp_rdp == rdp)
 		show_rcu_nocb_gp_state(rdp);
@@ -1632,6 +1633,7 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
 
 	sprintf(bufw, "%ld", rsclp->gp_seq[RCU_WAIT_TAIL]);
 	sprintf(bufr, "%ld", rsclp->gp_seq[RCU_NEXT_READY_TAIL]);
+	j = jiffies;
 	pr_info("   CB %d^%d->%d %c%c%c%c%c F%ld L%ld C%d %c%c%s%c%s%c%c q%ld %c CPU %d%s\n",
 		rdp->cpu, rdp->nocb_gp_rdp->cpu,
 		nocb_next_rdp ? nocb_next_rdp->cpu : -1,
@@ -1640,8 +1642,8 @@ static void show_rcu_nocb_state(struct rcu_data *rdp)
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



