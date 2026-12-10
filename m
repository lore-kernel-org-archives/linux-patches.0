Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915592;
	b=SF6ZrIbNkKTGGYvovur+C7kgLHTTl/ZuRBbWzyP+fOXsuoQ/PlgsTODVrExH9PHPLw/1
	 e99NlL9v5Qlz0Nq7ujxqsJB6fpmyiK/JDrshslXhn1HaX5Pioh0bsFLLCO0yPbel5XF4n
	 ftADGXWJ1XpMV+ILnN+/wJinhng7BWlYn1LShGSdxHPraz8EuICw0SzLwUynIbX9Rvd+F
	 iIEPFos6qt3NC8EvMM1oycN1XRboJzCggPQcPyAXgGKYl8fovMub78ZtoLBU+yI8BXFZ8
	 qDO4HafBopkdUWLBzQgEQhL+sWTm2R6XX1lO7tyXb4F0WrJvdgYIV2fLDkdMkk2j5WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915592;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKU5sv2DjClAEUEJYoAQ7DpXlTQcTPFc8xi1F1Tv18c=;
	b=g3xHG1LR5ZBIggVljOoBHGt8tD6xEkE1e63OAiJAhG2C5c13dQjz9g0vr2arRZuIBfIA
	 hnnwTUApLO3tlKVSNx8ZX+ZG4QngGNmH4VVHY4eaqv2nMHqLN9XXgwIZK5byT5tkJkKS7
	 82PyKErEr1ymqOr3DOsLp+zRSTJU4n2H9Xo5zA29ZcDrQK3IjOttN6UCZwaazVBgylpBM
	 ag4bUTZSVe3pKFi7e0/Gb791RRSC3Bxq/F/icW8dhusBubkPnEB/zTr6sgu3w6fraf9Tp
	 hG+WdP+kh2280/pUumPA50jpTSnt7C2Vs7RuyO1Uhg+a+molca7X8gkyGtjS59GjMBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=krap+5vi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41F38606A31D;
	Thu, 10 Dec 2026 15:13:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=krap+5vi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A0DA1F00936;
	Thu, 10 Dec 2026 15:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915592;
	bh=gKU5sv2DjClAEUEJYoAQ7DpXlTQcTPFc8xi1F1Tv18c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=krap+5viKWRlreLZM9FsG0tYm/pHNvBEOkgPWeTZfuP0Nn/iUgkab//OmQRqY9rZ9
	 LFDQUkjdONFU+DScxUYmccvicSbhtHv91mXGj3oC7iza76aCLsZjIzzkOI1HBUy4vb
	 c3pW2rKqFF1HbbS5u792S9Ij+vCkVs/8CS3BC/2o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Paul Moses <p@1g4.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Athira Rajeev <atrajeev@linux.vnet.ibm.com>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 061/502] perf record: Reject CPU indices equal to the mask size
Date: Thu, 10 Dec 2026 14:33:29 +0100
Message-ID: <20261210134024.788782796@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Paul Moses <p@1g4.org>

[ Upstream commit 82b4a28e758816365405e01d9ed09027d13ef77a ]

record__mmap_cpu_mask_init() rejects CPU indices greater than nbits but
accepts nbits itself. Valid indices end at nbits - 1. When nbits is a
multiple of BITS_PER_LONG, __set_bit() accesses the word immediately past
the bitmap allocation.

User specified recording thread masks reach this write before they are
intersected with the selected CPU mask. For example, an affinity mask
containing CPU 64 overruns a bitmap allocated for 64 possible CPUs.

==40343==ERROR: AddressSanitizer: heap-buffer-overflow on address 0x7bbab4000018 at pc 0x6195de57af45 bp 0x7ffe25545d20 sp 0x7ffe25545d18
READ of size 8 at 0x7bbab4000018 thread T0

Reject indices greater than or equal to nbits before setting a bit.

Fixes: cbd7bfc7fd99acdd ("tools/perf: Fix out of bound access to cpu mask array")
Signed-off-by: Paul Moses <p@1g4.org>
Acked-by: Namhyung Kim <namhyung@kernel.org>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Athira Rajeev <atrajeev@linux.vnet.ibm.com>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: James Clark <james.clark@linaro.org>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: stable@vger.kernel.org
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/builtin-record.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/perf/builtin-record.c b/tools/perf/builtin-record.c
index 30e57aae7f252..492c8568ff179 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -3532,8 +3532,8 @@ static int record__mmap_cpu_mask_init(struct mmap_cpu_mask *mask, struct perf_cp
 		return 0;
 
 	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpus) {
-		/* Return ENODEV is input cpu is greater than max cpu */
-		if ((unsigned long)cpu.cpu > mask->nbits)
+		/* Return ENODEV if the CPU index is outside the mask. */
+		if ((unsigned long)cpu.cpu >= mask->nbits)
 			return -ENODEV;
 		__set_bit(cpu.cpu, mask->bits);
 	}
-- 
2.53.0



