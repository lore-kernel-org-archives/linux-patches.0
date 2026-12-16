Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433510;
	b=NrosFlj8iJKVJWACd/kMWTxjsVMU4ab5d38wEyXA6tRR7fm6mPD/2YJ6cbQ/kCjzA/r3
	 i8gzetXfFhd62ai2TVfn2ZAKVwpNZE4xruTDs2mxcYgKQbaLSGX3/oHfG1UAU8JHTBQMm
	 jrIh0gmOPvJlAuHVhxWYPtUMJG6sV2IpcITl+m/8mP7SJ9feoWyKYaotjw0lUD6pwdbgr
	 K+F96Y2bMWyMlJ7oruFlW9uAaigPcxcZpcgJOmOoH1uQrs1riLMHg92RzPmyHNmKgnvD6
	 803JckAQUfHFJuB3pAQ2/nvYPXJyh4lT1oc9L2U+fBVOwNrYZrPUtienV6hcJ2YGhFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zKRTAVnuJVz3VZbYnmWOLf6qelxKIp3UGB6elijzPXI=;
	b=xeicIek7NehaHn4Z4UaACENm/+dqg7rZe8OzGPidgA5RZ9Q2+0ocpTxitasys/utOKzG
	 fRUlX/gg6Ps7+a4cqBJL+6sWWt8xA/e+KPryBgWNlkkiow1OMDB0hxHkiry+OnfajAoMp
	 jJXYaPdCeyYZO9vHHY13DshKMNmOWIIFIMy2e1EEt8GkS5hCB6qxsKq0NhMk4IDF1HEJZ
	 f0B9PQjhJMzPvZXSd/1BvjAOR4Pfr7RrOPl2S77cM2vMSAyTvl0S/arZeaq3KGKJ0QpOT
	 foZT15a1PmQ0u9OWJdfSmA8eNTu78/IntYnGYo0QWc92vIU3nO81xmbCIPwMatYs1KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cPkeByxD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E74C606A31D;
	Wed, 16 Dec 2026 15:05:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cPkeByxD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 78E611F01566;
	Wed, 16 Dec 2026 15:05:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433510;
	bh=zKRTAVnuJVz3VZbYnmWOLf6qelxKIp3UGB6elijzPXI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cPkeByxD4zc6T3a8zHZwD6p/3CVnvezbgJR/e8Vi1S4K1cD3WitfD2s9tuGhfl9qG
	 EztUsfpGmHUPB4LXi8OyXlssM07ZXIAMkjzfyX7utsSAEkxVsVFna/0N/jAC2qllRp
	 ChIpR1gb2UwQPYb2X4CY7vvVhRMvl6pr6TFH/xsQ=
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
Subject: [PATCH 7.3 0229/1124] perf vendor events arm64 AmpereOneX: Deprecate BPU_FLUSH_MEM_FAULT
Date: Wed, 16 Dec 2026 15:39:30 +0100
Message-ID: <20261216145348.242244312@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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



