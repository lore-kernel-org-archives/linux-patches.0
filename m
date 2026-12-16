Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440904;
	b=b5zFyw+P12/wCrMgyyGqiKaBtbDm+jn0CFV5uK7IaXlAlLmToKuMN+WoIKU1l8LRKAIb
	 /jDZGQdkcoXZJrlsLUdJj22l8SCcMZetEQdK0BYzVvlXtgyXlFDee028Rvg9W4TRloCAl
	 oqwyyrbmoTgm9gTz29ENdNDf+tJDYIKxsZL037b9TfuawPrEf500lgWsCoqGlqz1o157H
	 VzM5BZoeCAoJ0BMbktvu4krV6LJs8WxV1CbHafOJQUc9VWQhVqYETEuBb2hTYTyfd/b76
	 0A4sNGj0RdcslAqhQ04qwYbVAr896LVCjNN/lHup96K7H8r/2/EnzymkllV/Ff0LbPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=roiEpOYu7+tOG6YwlmdWTP6/01kF0Aqf4cwJvjxFGZw=;
	b=Wvqt7aY70YxOuPFuoTThhGwvnF+GM0R2GgIqXB8LI2Xrcd5aomVkAgAkpAsRS57creJe
	 ClE6mHcX0XwdTP84YvjOdOOYWHgW+O4r9ZKWY4bTAR/0dcJynkNFfXkT1zH3UmiO8oBPT
	 uVgSr2iJDT76w9ZwQ6Nj6ayzcbQpKaTU3DitNUfE/Jz7/oPVDTOpCUIrPqzcCi/St3Ii1
	 tcUG5Afny3vmm6+pYIcCg/fLEeVTQnb1+zBj34S3ZDmptSuS1x1sDgAeCsMX9jaU4lVRY
	 NL4F6IoaeqZj0S8XElg2frpccbibb3s6dCkz8kZ40tYvc6zrQ8O4+yc8MFFL6qhceiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mt+iBw5F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24499606A31D;
	Wed, 16 Dec 2026 17:08:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mt+iBw5F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80ED81F00936;
	Wed, 16 Dec 2026 17:08:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440904;
	bh=roiEpOYu7+tOG6YwlmdWTP6/01kF0Aqf4cwJvjxFGZw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mt+iBw5F+xgPoZl/fn465oOe1TEGVzK6eXf/JdffycmtvgGSSH3K/N+r1qkgEBWOU
	 rBbJJTmlgUbj5Y6vwM8eNyosiqaZD1pxaugNqG3AXCXoqwN0PIOyOfAPM9m09abdTv
	 V/bCddaU2slk8D7J5+8VH0Ie+jOv0GIN35iE0cpU=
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
Subject: [PATCH 6.12 235/747] perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT
Date: Wed, 16 Dec 2026 15:45:05 +0100
Message-ID: <20261216145312.175271614@linuxfoundation.org>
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
index a211d94aacde6..c3d5b1444f28e 100644
--- a/tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json
+++ b/tools/perf/pmu-events/arch/arm64/ampere/ampereonex/memory.json
@@ -33,9 +33,10 @@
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



