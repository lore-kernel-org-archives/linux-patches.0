Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440206;
	b=Ji6yoaKwCDHFLQ2ozTbDQYiQ4E9+tvMOAPp+qBkjzu8H5E/5Doti1EIZTb4iQG43iVLO
	 Fyefot5AlQunkMZnx0sRqMXpWd3w4kC1v5A8sE2aN8+dBbMSEw6bssD/vaDKP+8f9hknK
	 2EhIqnmnVWkQvIyFE64oDVTnRW6jdN93AkO54Lq0tPtT61IsyU2YaOm48HQLXMmmhQps0
	 JeAsVBNHjLwQUbZPoUO+G517/NBG0pMIiC3F8jD+xS5lAeVUtedM8sWPXMXy9/EPQkz5G
	 5udIKiVQ9x3Om6rip0Nu6aqsg10R02DHgCRtVkC0B6eHeOrYUr0TxnMsmfvLhjOvZqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c70+klnHW0edbyNkQg7BLT213kNkGZY0afz0e9O60vE=;
	b=v72iJ9jdRz+/pnL7ZoC/GhacbqtMCEAPEFYeF8ZCf0mr2l6G1FFDo1bn9tRA95rMfMyM
	 nsaUgzZgB2f1Ngxq9IfvhBYEPAdetvhjl1TzMA6yX6VZilZELAChlxR3g9/lizCHdgS0g
	 tOJjqBlicZIZNG4n9WO1l0NerAagHnLCAPJTpCUL5KXsZa5Inkxc11DBYoyzolbKsLvK9
	 Qc4GF6F4ZHSDMfn5sbjzvzXLg7vbPZbvw4FsXIgIcPG0VHsV2ibPSbqzbIPuRBY2FfY5u
	 O1Uk0tRX6ZO17ibyBul0lXrlhCo4AnNs8kSM1TmAe6P1DnzKJt2b4L5sGuctqw0BgYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0Pdk6C/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0773606A69B;
	Wed, 16 Dec 2026 16:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Pdk6C/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CF3F1F01568;
	Wed, 16 Dec 2026 16:56:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440206;
	bh=c70+klnHW0edbyNkQg7BLT213kNkGZY0afz0e9O60vE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Pdk6C/zgcdhVXM+JjKFOg33RtFzJTMK4umfbGqTiV9YhlhakxbR6MVDVEWAm7q8M
	 FjJe5BARuZpN6dUEnlm81R3DK/7iPRg25ezDM5jU0NOIpC8H/0igIfbB6y5QXrhABJ
	 BomiQE+01SO2JyrIpWD1rBCLWQgYAc5ihd75jIS0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	hongao <hongao@uniontech.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 971/986] kprobes: retry blocked optprobe in do_free_cleaned_kprobes
Date: Wed, 16 Dec 2026 15:53:50 +0100
Message-ID: <20261216145352.268654023@linuxfoundation.org>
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

From: hongao <hongao@uniontech.com>

[ Upstream commit f76d1c41b609b3e8f727fe681b7dd36bab71e3c3 ]

Once the aggrprobe is fully reverted in do_free_cleaned_kprobes(), retry
optimize_kprobe() on that sibling so it can return to OPTIMIZED.

Also remove the stale comment in __disarm_kprobe().

Link: https://lore.kernel.org/all/349359900266B25F+20260115023804.3951960-2-hongao@uniontech.com/

Signed-off-by: hongao <hongao@uniontech.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 49bb2f84fec0 ("kprobes: Cool optprobe when dequeuing from optimizing_list")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/kprobes.c |   18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -518,6 +518,7 @@ static LIST_HEAD(freeing_list);
 
 static void kprobe_optimizer(struct work_struct *work);
 static DECLARE_DELAYED_WORK(optimizing_work, kprobe_optimizer);
+static void optimize_kprobe(struct kprobe *p);
 #define OPTIMIZE_DELAY 5
 
 /*
@@ -595,6 +596,17 @@ static void do_free_cleaned_kprobes(void
 			 */
 			continue;
 		}
+
+		/*
+		 * The aggregator was holding back another probe while it sat on the
+		 * unoptimizing/freeing lists.  Now that the aggregator has been fully
+		 * reverted we can safely retry the optimization of that sibling.
+		 */
+
+		struct kprobe *_p = get_optimized_kprobe(op->kp.addr);
+		if (unlikely(_p))
+			optimize_kprobe(_p);
+
 		free_aggr_kprobe(&op->kp);
 	}
 }
@@ -1004,12 +1016,6 @@ static void __disarm_kprobe(struct kprob
 		if (unlikely(_p) && reopt)
 			optimize_kprobe(_p);
 	}
-	/*
-	 * TODO: Since unoptimization and real disarming will be done by
-	 * the worker thread, we can not check whether another probe are
-	 * unoptimized because of this probe here. It should be re-optimized
-	 * by the worker thread.
-	 */
 }
 
 #else /* !CONFIG_OPTPROBES */


