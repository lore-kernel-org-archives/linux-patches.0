Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441129;
	b=xFXvgDYaYZ9f7c/zupy1EeejyBgTUzPNV7gVIEajEdA9HEDKUMCBKAjChaZ2/8qH3G+g
	 lJz25ACIwkQh51XaPBH9wi6XgO58LgBzkVJaCnbHUYfDbJns/xrPv08NtFoVcmDVxpfmg
	 jnuCo0sAu1/x7hYEvreZe6lnhOu3jExR2QeZbmZX4oGImUGoMsJ3WyPCNFUvXWkvvTzPx
	 Vvmbp7QWTQAnIgJr0SYmmtOAiZMUZO8wddPa7O9Y/B0Axcn0FeY85CkUBOdvAnOGYnZZ/
	 7LWRmP5eNt7yOiKoOrzddWcKIeKzwZREgMeoRyUgGsVHO/cJm4yeE4xsSFvkfoSNEqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t02KFBgQNrElcF6RNmtCy6cBN5tMzED3ffRuY4P17GY=;
	b=IBLaCJiRhz1el8EoePxedkJLN2pJ21d7R05pL6CWk5o0IU3/yUbUb9JhnFGCYHOIiMeg
	 fdeiZ7OeUgfzZyknFPoKY9GVe92xzNU1BdWaqLb6xgtznjjhlJLwxC48oIV7rUNkJdTrn
	 JNgmKVidK7zRJBdd9PCtd1TVTL39peIDduL5X0gfv3/mVkGmXATah4JA4ukyGaXhaOMiw
	 lSgWlciC7KeioyWK6lAJW1KgwlkMuF8CylgH7ujiCdABsvlB5JrbDp4ENGNHn+R9GZCCv
	 cKem159B4GVI1ubG3dNb7aAj9SuDa4KjCfv05RTsMMqw/RWcZ/ix3U+DZ5laz9RgnoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oWi7NfXq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C752F606A327;
	Wed, 16 Dec 2026 17:12:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oWi7NfXq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CB3F1F01562;
	Wed, 16 Dec 2026 17:12:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441129;
	bh=t02KFBgQNrElcF6RNmtCy6cBN5tMzED3ffRuY4P17GY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oWi7NfXqDYHAD4egyPKcf2Bx10gNbUbDeJDAC3oSqNFohr2Xp4hD6jAnnvsHW4LFo
	 LfoVh2pGl8adtch2OUmafnwFrlhKYvsSP/f4L23KqZhLPGKKFHYnspfbg87y4+Ukl3
	 52OMXLgsp9vP9bv5XOS3QAcVksmkZoou11sUcjaE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Thomas Gleixner <tglx@linutronix.de>,
	Peter Zijlstra <peterz@infradead.org>,
	"Steven Rostedt (Google)" <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 315/747] ftrace: Use guard for match_records()
Date: Wed, 16 Dec 2026 15:46:25 +0100
Message-ID: <20261216145314.448146163@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Steven Rostedt <rostedt@goodmis.org>

[ Upstream commit 06294cf04500317c50b5b4c4c29440123cd15d48 ]

The ftrace_lock is held for most of match_records() until the end of the
function. Use guard to make error paths simpler.

Cc: Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Thomas Gleixner <tglx@linutronix.de>
Cc: Peter Zijlstra <peterz@infradead.org>
Link: https://lore.kernel.org/20241028071307.927146604@goodmis.org
Signed-off-by: Steven Rostedt (Google) <rostedt@goodmis.org>
Stable-dep-of: 4d0d96187340 ("tracing: Properly match strings that start with numbers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/ftrace.c | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index fc9c8707dac1a..c02fb52df208c 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -4868,15 +4868,13 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 		mod_g.len = strlen(mod_g.search);
 	}
 
-	mutex_lock(&ftrace_lock);
+	guard(mutex)(&ftrace_lock);
 
 	if (unlikely(ftrace_disabled))
-		goto out_unlock;
+		return 0;
 
-	if (func_g.type == MATCH_INDEX) {
-		found = add_rec_by_index(hash, &func_g, clear_filter);
-		goto out_unlock;
-	}
+	if (func_g.type == MATCH_INDEX)
+		return add_rec_by_index(hash, &func_g, clear_filter);
 
 	do_for_each_ftrace_rec(pg, rec) {
 
@@ -4885,16 +4883,12 @@ match_records(struct ftrace_hash *hash, char *func, int len, char *mod)
 
 		if (ftrace_match_record(rec, &func_g, mod_match, exclude_mod)) {
 			ret = enter_record(hash, rec, clear_filter);
-			if (ret < 0) {
-				found = ret;
-				goto out_unlock;
-			}
+			if (ret < 0)
+				return ret;
 			found = 1;
 		}
 		cond_resched();
 	} while_for_each_ftrace_rec();
- out_unlock:
-	mutex_unlock(&ftrace_lock);
 
 	return found;
 }
-- 
2.53.0



