Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916916;
	b=OjAPF+O5TTmWmXzFK59OxIPODtNb1kDJg6HxmUd0LlmfMKLszDe4kAQSqO+NFo+EJ8tl
	 bHO7fl+1V2iVqlbJjqs/WudTrigsmGTbqTLAQT6fKgVjoud12InKPPabS9nJ0smdktoLS
	 VR6adzfAYHXxrsB+iZR4gbmeJFsOuk4VZhzj6yYni8B5bw9AydS4vrEGTRCzbaHGcZNNk
	 avnRJCODZjxuXT/JAwHLNMffdm17wvG3wusZIpW0z/UhBXEcJjRVRpHEd+ge7G/h7KmS2
	 n5/Y1/rg4lKGsuXMGD0hUhm1dr+rGzq63fGK9C1SoHUsZnvtCIr+6E9JFKIzqkkdYMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mu8RiCaX1fOOT5ER35WkP9ds5yEbifO44saJ24wUyG8=;
	b=4UF9PwTYscsVo+0lL3Aaa1ngWaU/VB2Ibu/sN5AYS23IITWHGXkwzZZHdj5VJwnLovNV
	 CBXGs2hi5BCz6ZynVN2BAik8r7D3DV2Uk7rTtdE5yl8gkzEmUjR+ZHaKcP6rgnDcbAhmg
	 D8MSCtoSf340DmHph34FPwVK6SRX18oV2OLm9MBO863rm4uCHsHeqLmq0/29hMroUYbub
	 fjZZYAiHnlqZ/TUmquB5oUolsai1eecGsX3HVGO4SyRVJCnBydZcuhQbp/SdHahp3zA8A
	 6SetiLS4MiMF1SMUtSQwvjcuYrsZyqIsvtrxFdh5jlVMAb9UwUCEP7sL2pDQgp68ILw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p9i3JIjw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253E5606A33C;
	Thu, 10 Dec 2026 15:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p9i3JIjw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8971F00A07;
	Thu, 10 Dec 2026 15:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916916;
	bh=mu8RiCaX1fOOT5ER35WkP9ds5yEbifO44saJ24wUyG8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p9i3JIjwaYfGLyxOpJpOW9+9vV1ca9sSwYyx/fkfCg7mRaC6+mMBI8OJ+DXAa+0hT
	 Tgr2feiPrpOC1ayYiNCphY+Tcwbjp7pPUlVCzDzfyMcO+hFZ9Jj6EVh7a4nnRhpu8a
	 F1EJ2vBay5bGhKnSq5iEej3t4O6jh9Km2qeyyjkg=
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
Subject: [PATCH 6.1 045/443] perf record: Reject CPU indices equal to the mask size
Date: Thu, 10 Dec 2026 14:34:08 +0100
Message-ID: <20261210134021.017063639@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index eac672d02e94b..19291f060e70e 100644
--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -3546,8 +3546,8 @@ static int record__mmap_cpu_mask_init(struct mmap_cpu_mask *mask, struct perf_cp
 		return 0;
 
 	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpus) {
-		/* Return ENODEV is input cpu is greater than max cpu */
-		if ((unsigned long)cpu.cpu > mask->nbits)
+		/* Return ENODEV if the CPU index is outside the mask. */
+		if ((unsigned long)cpu.cpu >= mask->nbits)
 			return -ENODEV;
 		set_bit(cpu.cpu, mask->bits);
 	}
-- 
2.53.0



