Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383948;
	b=L4ySMnRzij0Pszhk4tsdxgThLBKxuX2ENXiFJhZ8L15VOyS5Enp8HhGUXeoLdJwL0Q/J
	 7in8fxqqgojXLwXqZ/qRMsWFSRJtdOYXuZOZFtO4HamRuBO9eHnE6ERsn0jF9U1GJmeWY
	 AAlos7G4Ja7VCVbQ7kKmTAMm/BcKo1rigPaet03otto7ati73U7YCIjNNhjqC9GcWGKo7
	 8OxeK4hAOU9UPXATsUMztzoXAaoR015Iz9iR2Yyqp9hhSdZ2VbY+/GMF7BSMoIXHM5LX1
	 PfWCNMeJkAhK2YbWvoek3UYpQZo6U5w0mym0GWpb4opyfmvClYWy87NaGlvZgGK/Wtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383948;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=436TSsiCAeCDoZ/g80s01WZ2nF8fBp41tO++35nJ0AU=;
	b=OkntQzS4SrSOuMJ7hJXkq9hP5N8gVGog0C90rWqfYJAB/tKK7NQctPZAXPrynqNOh+mX
	 1kjUZKB/cBjoIM3wr5DBVx5ZrDRqX1PYlEiOOApKVdff3SkZd5qafitZkyi8m6lNY06ag
	 fvgqSxYslxjkCU9941iDlAOf6uuS7qvHRt2wBpzDrDVhepjczrKdJ5FbQticNWXlSLAFu
	 xDNYPO1Qgc00vB17279XZOJkD1lZ3Q86OoFSEiRvGIHLqp/BHnQ6yKqdhGhq/sXL+BdAo
	 5V52naOeFpn+OUm0kw4oPIhfpbd6VjE3uvyjWsuOw5sfhWBa3oHBKZ6z43wzC90uvNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bRrwV8e4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A4E606A32C;
	Fri,  4 Dec 2026 11:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bRrwV8e4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597151F0092C;
	Fri,  4 Dec 2026 11:32:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383947;
	bh=436TSsiCAeCDoZ/g80s01WZ2nF8fBp41tO++35nJ0AU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bRrwV8e4yI2KVRokH4ooULTatqsWw2g8Fc9YOzzvXZHuR/yWsX2NXjJLNleHrOxNe
	 JGUR1NiCBrSE9JdtMXSvRdIlQQb0U1J6nT1qdVMbZEHRKrR7SvXE9/3EiviGTHH4vB
	 eQvhVDOUT6szTDWk2R0NgoamSRfm+9wFuRel4qeI=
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
	Arnaldo Carvalho de Melo <acme@redhat.com>
Subject: [PATCH 6.12 433/555] perf record: Reject CPU indices equal to the mask size
Date: Fri,  4 Dec 2026 19:07:56 +0900
Message-ID: <20261204100626.108035457@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Paul Moses <p@1g4.org>

commit 82b4a28e758816365405e01d9ed09027d13ef77a upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/perf/builtin-record.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/tools/perf/builtin-record.c
+++ b/tools/perf/builtin-record.c
@@ -3580,8 +3580,8 @@ static int record__mmap_cpu_mask_init(st
 		return 0;
 
 	perf_cpu_map__for_each_cpu_skip_any(cpu, idx, cpus) {
-		/* Return ENODEV is input cpu is greater than max cpu */
-		if ((unsigned long)cpu.cpu > mask->nbits)
+		/* Return ENODEV if the CPU index is outside the mask. */
+		if ((unsigned long)cpu.cpu >= mask->nbits)
 			return -ENODEV;
 		__set_bit(cpu.cpu, mask->bits);
 	}


