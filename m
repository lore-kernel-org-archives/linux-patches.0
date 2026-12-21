Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869173;
	b=o+h3VDPmseeDBRh738Y0qqiaZ05E2iW4zUjBRGHJbNOgRV7cziucDT1U9TzVwISX4gmm
	 ajAGtMxnC7zVqeJjKGrEcPLcs7a0CSIjy9iVNR0ZGflOu690IiiBnw46URomOMCwLIP7t
	 BRTkY3E5fZ3FEEGMG5GhmiplkiUburtUXfPhI5Ub48N2VXK79XWKcSfCvXROYszVbmlfU
	 487CevrPB1T1yVQCp7p74jSPAy8XP7Y27klxOsCNlx3Xc7++HPEiLT58X80xhOzl670b3
	 Rw5dqpIdL6f35Ykw/H3wSn2VIOThOD2LgTuWO4tmy8OvmwdqtBQm3KNj20cGA4LQcqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FSHZ0euEhw2mxsJ2aQcz6MbNY5UaCmw9wpBk1bdOrDk=;
	b=RkdjSMvFb4h8shjYGPdjR7HpCfpFMLc+AjwXEKeinahHwwvBxkbCVDqeZJUe4KdCFugY
	 kMWhEjyeick9OgogVSKJp/BfOlJ6d+R9/vWAfqKGwFk86jJ80GRALVNwdiDFVlhBejE78
	 QhucUBGWDFZpNY+VV3GyUFzj0oOXyaYcyKT0lZ1tRLcFL/GCN5XJq+xCJVde3CWdsfNQu
	 E0LOjqBAt8K9M8R0AJbCtFAwAW4VRsb3UBcuw8qrpFXR1HT6A/Mioa1hsPaZOT3LnXxdl
	 LAWcGslHQ+fKgPBu69gcLHpBgktYhpyk73xaNV7RvBKb4snb2jYLFA9WKn+s0DpYJAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cjg2A87l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3026606A31A;
	Mon, 21 Dec 2026 16:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cjg2A87l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 302291F000D9;
	Mon, 21 Dec 2026 16:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869173;
	bh=FSHZ0euEhw2mxsJ2aQcz6MbNY5UaCmw9wpBk1bdOrDk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cjg2A87lN8lAB5naXh3GKdeHIYcFv3kNA0kdrw9DbMZSX599TasdIQ01/p172h1Uy
	 gWqRX9OKWFKSlXUchGsfvFrE7Eb1TlOunsTebPsT7ESwE6uVFBEFb2JKcojhpshdAi
	 0N/X8eQvi2gOsAGyUjtc9eEfhAGaPpcX60MYk6JY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guanxin Li <202635561@mail.sdu.edu.cn>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 291/359] perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()
Date: Mon, 21 Dec 2026 16:53:11 +0100
Message-ID: <20261221155112.804373334@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Guanxin Li <202635561@mail.sdu.edu.cn>

[ Upstream commit 5be101d64ca8a26a1f513e2f449a9c9fdcfa6750 ]

uncore_type_init() stores the PMU array in type->pmus before allocating
the events attribute group. If that allocation fails, the error path
frees the array and its boxes. The caller then runs uncore_types_exit()
on the whole list, so uncore_type_exit() accesses the freed array through
type->pmus.

Assign type->pmus after the last allocation succeeds. This leaves the
pointer NULL on failure and makes the array available to set_mapping()
on success.

Fixes: 629eb703d3e4 ("perf/x86/intel/uncore: Fix memory leaks on allocation failures")
Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Link: https://patch.msgid.link/20261213120826.2466008-1-202635561@mail.sdu.edu.cn
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/x86/events/intel/uncore.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/events/intel/uncore.c b/arch/x86/events/intel/uncore.c
index b2109b37ea7f4..79299cb8d4d52 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -1026,7 +1026,6 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 			goto err;
 	}
 
-	type->pmus = pmus;
 	type->unconstrainted = (struct event_constraint)
 		__EVENT_CONSTRAINT(0, (1ULL << type->num_counters) - 1,
 				0, type->num_counters, 0, 0);
@@ -1051,6 +1050,7 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 		type->events_group = &attr_group->group;
 	}
 
+	type->pmus = pmus;
 	type->pmu_group = &uncore_pmu_attr_group;
 
 	if (type->set_mapping)
-- 
2.53.0



