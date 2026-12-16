Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440898;
	b=nQhXGrzM1p5VygT0wTOs8sGaKTBr+wExwUClnbyqWuyz2GRh9+v89ncjIFXGsV4G0rSm
	 Ywi8ZY6AtXpQDNxtbLL9GXOMhDr9nFya4StDWHAoSQv6TGJkb4v9Q40YesISFnv0BFJxi
	 0SAjz/xtMZkj2Q91Zw//T8HbhEgQz4TM8aimcH6mBa1HEf6NZyNBKZBGl4BKFMJEX7tNi
	 7rpFxbrvHtwI4Rp5LU92iD6PFyu75SC7Y6DegejtVnV1KW23tuqkIRigxXmtMgBpF2aim
	 UnEDzPaeyz7YO6L+709KVa1DLSXDt3kcIXCiPf82KzWQO1X1Gig49XNmabFfypy2Yfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440898;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4Z0R6utSG9ZXTrSsAYccZhfjoZrPZc8KLn2OZtcezwk=;
	b=c79jq8GlDVch9dO/6qvxq7pNac1EZ2edJin8MEGt+//wxCbK+sbEcTY0KciX10VGoBsW
	 dUGo5n+IChNa7RY76UgVp/Hqdts3ZCC3VBtI46jHVk9DaYhAA0NJkZQzFBqJ8ssymSZZo
	 bKULt/m9iVeMTZ3c2WKhaJ86c+gs1pS5Bm2TbTn9S5tJcdYxYiWCFG273G9AmobDZ8FbM
	 5upHWI1zEX3/cu8PaZE6JXI11eDuLuKrlNwc7hYsK2K0KuiQH37jnmGxiXvsldxCE1L0t
	 o9OoMtEBk1kDuyNv5lYiQMapao+r7K/WcWEFsN2ucRunbkgJck+QgA6XZFix5ZTE4Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=st3HoXy6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D43A606A31D;
	Wed, 16 Dec 2026 17:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=st3HoXy6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0278D1F00936;
	Wed, 16 Dec 2026 17:08:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440898;
	bh=4Z0R6utSG9ZXTrSsAYccZhfjoZrPZc8KLn2OZtcezwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=st3HoXy6SE4Lm736C+nvf271kJQTboVSfDoJe2S/pI3MFbRc0uI+rIiEQ4ZnVdWXH
	 Y8hr/bKPHKW+6UZh+guqhTtShDPvg/5ZEEPvIcPdLuZeFt64mo0/zbb4ekxHvcWbHG
	 hhQaN/+iUKYz+UTeb/ynZhtAo9shrVPE53p85XRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <james.clark@linaro.org>,
	Li RongQing <lirongqing@baidu.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 233/747] perf intel-bts: Free the old snapshot reference array after growing it
Date: Wed, 16 Dec 2026 15:45:03 +0100
Message-ID: <20261216145312.121807430@linuxfoundation.org>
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

From: Li RongQing <lirongqing@baidu.com>

[ Upstream commit e48155a1bbf1a867d76241c66bac270aa0509dde ]

The snapshot reference array grows when a mapping index exceeds its
capacity. Its old entries are copied into a new allocation, but the old
array is abandoned when snapshot_refs is replaced.

Release the old array after copying it so expanding past sixteen
mappings does not leak it.

Fixes: d0170af7004dce9c ("perf tools: Add Intel BTS support")
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/arch/x86/util/intel-bts.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/arch/x86/util/intel-bts.c b/tools/perf/arch/x86/util/intel-bts.c
index 85c8186300c8a..b356de2c2e487 100644
--- a/tools/perf/arch/x86/util/intel-bts.c
+++ b/tools/perf/arch/x86/util/intel-bts.c
@@ -295,6 +295,7 @@ static int intel_bts_alloc_snapshot_refs(struct intel_bts_recording *btsr,
 
 	memcpy(refs, btsr->snapshot_refs, cnt * sz);
 
+	free(btsr->snapshot_refs);
 	btsr->snapshot_refs = refs;
 	btsr->snapshot_ref_cnt = new_cnt;
 
-- 
2.53.0



