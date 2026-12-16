Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438092;
	b=HTN09AR3Rk83pIxbXGRWWUaul7EAlKRmkgvgqIDR/Qf9D1PrfE1ZDGsU9SlRrgbr4cmS
	 5d8ibLIo8rdF1OqXg8ONUVgz2SqWhbB4n/Z2Ep6dgP/G+fNApYuyscSCY1GYCs3ihpZzA
	 gIf557gPvT2pGQWLCu9pPCFizcYMnVOuhAsoUEqONgUubTMDzr3LU5qZ0SJDYr7zeuGyY
	 FalbZFG/nV3SfwKi+YXU7Ati/MMyUPPTMaEiS+63Jp0fY4x81nQl2H1EUKse5QYQw8Jg1
	 IgoPWpPSJIb2xZArDKN+8Q30FHnvvfOcswJsSHo/CF27YVGn5bAjL4wCzYWLI4Lr8Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438092;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PzLHgqdJt/acXwbthiLjp88gEtv8YRvHJKjGYWRYcBs=;
	b=tBJWIjFq6FWK1UNE79c71Axzd0YuI0DeVw0pwrPHtSNnQ+yKUqYlHVn6swizKN2f54iy
	 BCFtZnVu0TL3miU9T1RFY/tnsaJAmnstHejordX8vmh95OEAUdMBqnoHDQOOsNEsFR716
	 OsFOsZfwhj2dg3TFyAsibThUuRLswyOkrcIad0vah88nzJoagZ/5mbIJ0KZNXcAehcQbQ
	 CGZ8X7nWqE/3VGCGnKutZ5eNkmKJ6QyfQmcF+FbNLNDHpOGDO4veBoN7HFkqPq+yCi/IN
	 X59Nj316n2nincb01OOJ1/xX86Z21xG5fJ7g5SMLvIjUjxwLKmVzBR/AhCGOaJEn1vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tkKl7rQW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1C3606A320;
	Wed, 16 Dec 2026 16:21:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tkKl7rQW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79EBF1F00936;
	Wed, 16 Dec 2026 16:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438092;
	bh=PzLHgqdJt/acXwbthiLjp88gEtv8YRvHJKjGYWRYcBs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tkKl7rQWCtXp0O3PBD7yerqLIYFf0MqQ885zRpyeg9BihjaktrLT7L+LoicUnzwO1
	 s245SFkMpM60d54j3bl36iqjBD7GSAzsNOSrwO1DDQYjD0GiR9HJdAjHDNrgwg170x
	 0hafE/mpdC4rT+Q62LRVKcmAE5wP7+VzTx1VZva0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	James Clark <james.clark@linaro.org>,
	TAKANO Mitsuhiro <takano32@gmail.com>,
	Ilkka Koskinen <ilkka@os.amperecomputing.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 218/986] perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT
Date: Wed, 16 Dec 2026 15:41:17 +0100
Message-ID: <20261216145334.686354733@linuxfoundation.org>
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

From: TAKANO Mitsuhiro <takano32@gmail.com>

[ Upstream commit a89a17e152c8e78795ba4b2a28583f1e727dd6f3 ]

The AmpereOne tables renamed event 0x121 from BPU_FLUSH_MEM_FAULT to
GPC_FLUSH_MEM_FAULT, but the AmpereOneX tables that followed kept the
old name in memory.json, so 'perf list' shows both names for that code.

The old name has been in every release since v6.8, so scripts using it
must keep working: mark the entry deprecated, as the x86 tables do,
instead of deleting it.  It still registers event=0x121.

Fixes: 16438b652b464ef7 ("perf vendor events arm64 AmpereOneX: Add core PMU events and metrics")
Suggested-by: Ian Rogers <irogers@google.com>
Link: https://lore.kernel.org/20261021224527.167637-1-takano32@gmail.com
Link: https://lore.kernel.org/CAP-5=fX+2eRGCHcU43sqU=gi9iKvxqyS6ipwRSnvFcap3D+QzQ@mail.gmail.com
Link: https://lore.kernel.org/42801873-8908-07a6-aed1-c7076c689e8e@os.amperecomputing.com
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: TAKANO Mitsuhiro <takano32@gmail.com>
Acked-by: Ilkka Koskinen <ilkka@os.amperecomputing.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json b/tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json
index 6c06bc928415d..114f95e41e0d5 100644
--- a/tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json
+++ b/tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json
@@ -35,9 +35,10 @@
         "ArchStdEvent": "MEM_ACCESS_CHECKED_WR"
     },
     {
-        "PublicDescription": "Flushes due to memory hazards",
+        "PublicDescription": "This event is deprecated. Refer to new event GPC_FLUSH_MEM_FAULT Flushes due to memory hazards",
         "EventCode": "0x121",
         "EventName": "BPU_FLUSH_MEM_FAULT",
-        "BriefDescription": "Flushes due to memory hazards"
+        "BriefDescription": "This event is deprecated. Refer to new event GPC_FLUSH_MEM_FAULT",
+        "Deprecated": "1"
     }
 ]
-- 
2.53.0



