Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869972;
	b=olIorkBrbqtXT8vKx/jl1Sy/9lHDgabwFZHqnL+s72TPVnnfIGbGJtogSSHVGTLZ1hyO
	 XGxpLUnkZywTdE3Tyzv7MakULbi6Qp6/Ba9PjrdcuaetumPEc5Va4FDuUMJhzkKt7k1Pt
	 TuiEGi9t25OUzdbP2J2G3PX+JvKY6zTSJfWNYqeMiaY+KwD0xcwrgMU+4rqN0CWX3Folg
	 lyNDHDFWQ7Zx8vn/j4TRiWUxPC8ijgceXUk/rPKlp2JAGqjgrfgy/de2+RVW42hfF96h2
	 qqWtg9CN05bvQu/2LHdEIcJhIKKxOKBVr2bWuqQ4nro7QEVrA3BrPExUfkPUoAOD3Dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hVITwNXnC/IcXhqvLqJA3ZxJBGDd97Mj6pARcUN3gLw=;
	b=HA8xOF9KGaOy/qLa9Op1m9vzKLKBa+Z77roGI1n56z+Olau7xdy2FfWYxyyGiIt6SN55
	 /iGnbN5jUbOFAQnwQGwQW83TB86t99JZaypUt0bMe7nU08bqaJKxS2aIVXlhfmN20cvn2
	 qEd05ACuz2n9d7uBs6BmLolZn1BrCOSc6hliIy0oTu0VsdAmrDPCPKXHDn67f/bKkkfUb
	 oNLWy21cmjAV5lWBKLnEcAMTZg5QX7I88jpSXj9BGV4EZpLD8JS4X5iuXdR7hJLQiGCBp
	 /G8bS+mQ5kjbySrFVWkcuPRRtkCJpufQ0hzzy7GXFIsUU5e9nJt4OA4Znfk9ZZB/KnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gcX8ZbyR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2A6606A31A;
	Mon, 21 Dec 2026 16:19:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gcX8ZbyR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCED01F000D9;
	Mon, 21 Dec 2026 16:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869972;
	bh=hVITwNXnC/IcXhqvLqJA3ZxJBGDd97Mj6pARcUN3gLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gcX8ZbyR1azH94528qXvE2nk38V2i7+Hw5aXGlNsIm/QtLYU+TYLjgGjI+f/FbS6h
	 oT/+vVeNXiZBLR2+teRGuWobzIh5vT3wbm62P81MQkyAD/qnncS7//n3hZAb6KRZqG
	 ZcYy5JFiw+koahyuES/Eg7GwjKaaPx0R2z/J7y2w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guanxin Li <202635561@mail.sdu.edu.cn>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 250/336] perf/x86/intel/uncore: Fix use-after-free in uncore_type_exit()
Date: Mon, 21 Dec 2026 16:53:11 +0100
Message-ID: <20261221155109.182985689@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
index 3d9973c416ecf..f89fdc44ec0fa 100644
--- a/arch/x86/events/intel/uncore.c
+++ b/arch/x86/events/intel/uncore.c
@@ -1005,7 +1005,6 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 			goto err;
 	}
 
-	type->pmus = pmus;
 	type->unconstrainted = (struct event_constraint)
 		__EVENT_CONSTRAINT(0, (1ULL << type->num_counters) - 1,
 				0, type->num_counters, 0, 0);
@@ -1031,6 +1030,7 @@ static int __init uncore_type_init(struct intel_uncore_type *type)
 		type->events_group = &attr_group->group;
 	}
 
+	type->pmus = pmus;
 	type->pmu_group = &uncore_pmu_attr_group;
 
 	if (type->set_mapping)
-- 
2.53.0



