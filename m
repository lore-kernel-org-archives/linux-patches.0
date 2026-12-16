Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438220;
	b=LLTrEWISW5+NPQg3gB561yPL55xc2KAIfyFiXIBJ3+flcJnY4mIHKUJR49Q8EyA/wArp
	 /1f3Zvg5V54F8JbIsVc5IHmClhh269j3SFFdtwqS4vtoSQyGQCnPv4sy2J0c5tR9ZDkhV
	 +s4hCSLQ2EpzRVxUhbOj+YckKLFxJkTHjH72mNKyTCJVWwpVVOgwlge/NDsOcVqGU501W
	 Jt/2RKGdg9X8nA9cypy6SP/Eyq47t9gyXmdX8pCYT5UlQ2Gad7tnW7scC6ikra+z1rj/5
	 0YFte6pCcErVyAnCvSF5DpKrOo+keMkaG9ZmfYGQmkFmREMov9LT8SiRPS3pcbs/xxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438220;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2KyUdchrpxPuZhtNsSqlA0IGCIpMnr3XUUuGJC1AbfU=;
	b=Gq5HjYfrprHFggW1gvsv6Jar5vK8V4ijDxWAAwESUJigpRJ+xfmHGla3N4zZ3XrYCKG9
	 XEuMTvqBxvbxvLIlkNSry9YcKD66YUnlvIC/xVVaZeCT7LwFRGYiXtFdIfvd7ldtziRvV
	 PppUUvZo1SksdObuZHADjv/FyjJPyz4397oiwKyZsfJZ/4ZWD6XEZJfXvkf+FRNklCF9m
	 k5YOt+duZlCIMRBy4J2wXJqPJOqhrbk+yW9xgVPNis+q5UHvMetuQsnPl/YOSA3StQ/aC
	 vCKkJkyw073OMUUPGrAoXXDgu1w/fPQPsjT1B+T5hyTsIN6JPXi7fpLQ+7l44mGpp4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yXltXt5G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24FDA606A324;
	Wed, 16 Dec 2026 16:23:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yXltXt5G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E4651F01562;
	Wed, 16 Dec 2026 16:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438220;
	bh=2KyUdchrpxPuZhtNsSqlA0IGCIpMnr3XUUuGJC1AbfU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yXltXt5Gb26/dIiK4VehR6BN82aq9Nm0IFDOOEA3Zmbdrw6T1objXo3qrFQHLiPPo
	 IXFSPuMfLZXUHsOGg7aWhU5SdgKTz+3WSbRXgN/NHMtrPyaKY0gGXUg+78/XiX/bXs
	 mZ5pDbtq5Nav2nHmCziswg3m052/VvEqGWMz8wvI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	kernel test robot <yi1.lai@intel.com>,
	Dapeng Mi <dapeng1.mi@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 228/986] perf jevents: Dont encode MSRs with no value
Date: Wed, 16 Dec 2026 15:41:27 +0100
Message-ID: <20261216145334.906925586@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit 1c264cb18f718bd30f9763de2f0fc65ecc0073fb ]

Fixes the events mem_trans_retired.load_latency (EMR) and
mem_inst_retired.latency_above_threshold_0 (NHM, WSM) that were having
their ldlat= value encoded as python's None.

Fixes: ffc606ada3d7d8b2 ("perf jevents: Add python converter script")
Reported-by: kernel test robot <yi1.lai@intel.com>
Closes: https://lore.kernel.org/oe-lkp/202611050801.67bb4af4-lkp@intel.com
Reviewed-by: Dapeng Mi <dapeng1.mi@linux.intel.com>
Signed-off-by: Ian Rogers <irogers@google.com>
Acked-by: Namhyung Kim <namhyung@kernel.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/pmu-events/jevents.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/perf/pmu-events/jevents.py b/tools/perf/pmu-events/jevents.py
index 59426ba68de55..c6a315ec306d0 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -393,7 +393,7 @@ class JsonEvent:
         event += f',{value}{canonicalize_value(jd[key])}'
     if filter:
       event += f',{filter}'
-    if msr:
+    if msr and msrval:
       event += f',{msr}{msrval}'
     if self.desc and extra_desc:
       self.desc += extra_desc
-- 
2.53.0



