Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387406;
	b=Kb40WLIZhShjvq44Ab9iWMu9bzKwBcJ7PdUot75y9/EoIOPjkxIihWIFJTYHXP2N29T6
	 tkK/MZQ67Kw7bfU+UJwcDKlb3/E3qvRCtbejhW3Dy54CWqQV7fIZlFPY1PGxbImtoyFYb
	 7VBFPAIksFhC5ZrgdAZefWSYGsyAMaOu3j18+wSdRRmpwKl6/hc541qWmpg5v5MsY+4Ze
	 vu4+SbzR4MZtqVsIOkjwhqelUCW+JJOXNLseSpXxvsFaXzdWxJCO8Hvu7EwAXk4dWjTKK
	 DndMcLWnQJ1X3rSdjTWe9ubT73BseDS9ksbzuc6tlkN6wcsvHsOAwiP8/o47BU/Hcag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TfhSMirLWENTH/o+Wra0dFl/ZqVtlUmTCH18ZamMmVE=;
	b=BVLDqzqyh9ecV2dG7buxUod2AbmsLQcv8WP2mzaKbQ6Hr+l7bzkZS1WGP7yT5nIIiY79
	 dJStTyCy2NGIdW/+yojyq+pwGbvGc8vDug5WyxX4mXGQX4FD7+BwvIUvFalu6hPQTIdP7
	 CK9hY1jcYAF7a4C+D0jxxMJNozzzBCFO2daS29Cb5bA0svlp4b3vw27nmy6mYVZ08Bq5q
	 t1PEhDL3Sq3ty4//QzHAuzdlEht3EYB6d0kHhqIs/qMNjxRzTTuIhYLokiL6lKaIJJhGc
	 /+5E0D/yT1yiWznlejoCsAiJG08MgzWUCeCdUP6EUhnYGoL4VfVd8VeXWq8YfW7v/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j18+040X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E897E606A322;
	Fri,  4 Dec 2026 12:30:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j18+040X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2CE31F0093A;
	Fri,  4 Dec 2026 12:30:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387405;
	bh=TfhSMirLWENTH/o+Wra0dFl/ZqVtlUmTCH18ZamMmVE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j18+040X9sQeU70mRa+KFonI8swo0HFjUonw3zQsq01ixZdxtc+vNndiE1D1stWM/
	 DZryAgvkYBPg751uHMSwcFhckrOqbUbgMv/KzJTPHVRFQ7EIcskSl2n0xOR8uqHPit
	 L07lPZlKISQVpgD6juXc07zkFW2X9hGFpkFDKXHQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haifeng Xu <haifeng.xu@shopee.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeelb@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0228/1059] mm/memcontrol: fix typo in comment
Date: Fri,  4 Dec 2026 18:55:59 +0900
Message-ID: <20261204100650.180240439@linuxfoundation.org>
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

From: Haifeng Xu <haifeng.xu@shopee.com>

[ Upstream commit 08e0f49e9991b175f2cda7ba32a7e9f1320dcbad ]

Replace 'then' with 'than'.

Link: https://lkml.kernel.org/r/20230522095233.4246-1-haifeng.xu@shopee.com
Signed-off-by: Haifeng Xu <haifeng.xu@shopee.com>
Cc: Johannes Weiner <hannes@cmpxchg.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeelb@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: 7809ce47b056 ("mm/page_counter: avoid integer overflow in effective_protection()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/memcontrol.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index ae060f1772b11..b85e9cee6f22f 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -6833,7 +6833,7 @@ static unsigned long effective_protection(unsigned long usage,
 	protected = min(usage, setting);
 	/*
 	 * If all cgroups at this level combined claim and use more
-	 * protection then what the parent affords them, distribute
+	 * protection than what the parent affords them, distribute
 	 * shares in proportion to utilization.
 	 *
 	 * We are using actual utilization rather than the statically
-- 
2.53.0



