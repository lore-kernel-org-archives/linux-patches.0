Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442862;
	b=LCvrH5oloaEwtJtVKF3GiXK6qzrRiQ8NRh2KtFXpW//tnI/loudDRoUlnFLmMYxU6+fK
	 /CMY9nJRsCJ+/yELcqFcJsnAP44a8/cccMsf6vE9i4FA96h292sbR0GM5LpAuc+wmQBoA
	 A2EXNoGaWKdbOgMfL5s9wqjlApXTFmYYVdkIHMFMERvc3T3umvSGUPwZwBnF0ZwFigb7G
	 sVkVvfC04qkaLUgr22ZhLhnxTm40AEOg1sr27lGfAg5J4mfM/We8X/jz9lhZGeOmShmGT
	 AhSramLHp/fGBxoloVmfkv1wS3IwHY4a7xWjm8se5rq56d3+mb2pn7Dc5s2A81x1fVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JOjKDv7jbuLFcaA4xGnKrVohTndSlmBdW0j3AWo9nzg=;
	b=Q0X45fFEN1G4meqFBoulV98YGumR9M08Q6G0TyMxgcbai1gR88kcdx7uYN2KDxe0lU9T
	 sXSAZay52zd+Ynsg4OgYOht6zVroqk7+poYMWgX5FDw4fpeQbTKvNEyoEo6nnLRGEvNmC
	 98dl3QFiIs/7qQ8dsifY9UMKLxotnHjd39BD99MnZz0F/euTXvn7s5ahuTDCE1fr1pqga
	 xnJdN98nZ0k5PAOp2T/fal/k6iTCaAIOEezgJvXWHp9HCqbaitaE5B3B9aEyG2utMo1Z8
	 2efuulot84LynKt1R6adwPdgDj+Vot8un/wC6C1kKss8SwpMnTSPBHK4qW5H/+vJGhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWYJ7U7w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B07C606A31D;
	Wed, 16 Dec 2026 17:41:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lWYJ7U7w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B62D51F0156A;
	Wed, 16 Dec 2026 17:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442862;
	bh=JOjKDv7jbuLFcaA4xGnKrVohTndSlmBdW0j3AWo9nzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lWYJ7U7wRlxX2t8eFl7yRCmkWX0WUxTbuxLkOIOWrOPVQHQ704HM9QGpSvieYaBqd
	 ERKbmBipAljPS4UpxLYlRhzkyYPY6jrOdbFhgWVSLrYY7n0WeivkPhb88qmo7dicDU
	 M8dAPRXEtQ+bQHLA19EteAl/wwFs1M+//JF108EU=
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
Subject: [PATCH 6.6 186/631] perf jevents: Dont encode MSRs with no value
Date: Wed, 16 Dec 2026 15:46:02 +0100
Message-ID: <20261216145259.091512946@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 40b2cd98abf86..c6eda6aa48e53 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -351,7 +351,7 @@ class JsonEvent:
         event += ',' + value + jd[key]
     if filter:
       event += f',{filter}'
-    if msr:
+    if msr and msrval:
       event += f',{msr}{msrval}'
     if self.desc and extra_desc:
       self.desc += extra_desc
-- 
2.53.0



