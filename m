Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440906;
	b=pbju+MAsDl4B/14bfNX+gGblRgrhkHynU58K7WqbzXVUwG7kMvHWGkoL5T7HRKbAZjKO
	 F7fewdq5LAD7NqLqxbo+Ihib29/bEX3lYr4PvLlQXmsC5TZOaJFxPe9U5GdPCZJCoeeaK
	 XVxKyRKCbWdBiXM+3kB5UDR2G+N7PGXvTa3N1Kk58ecdTgj7wPr3CR5VPF9H+kyiQVyIg
	 3IYlywZ7Wcu4cYhMoUaPZIa99KtcSzwhkLZvQZt5yPzjk0OL7uxPSCjCa764uGvXeqIQ4
	 A72XwVwnsEVcJs/DcIN2ONh5OGPX3Q3F2WHec296UoJ/NzHqj8vxWdu+0Cebu0mGvBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440906;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gKiBcpLXPTz6ZnJyta/vrnyhnzlUwvZcFaTpuvZsKZQ=;
	b=MCcuQpk+6cXnf+tA+D38mbnyzcVuVTjE5oX4/JMnRYY/HivrroaoW378FOj11ZkccPJk
	 k4Zb6yZrwa9jPHoTvNH7HbCUCyV+nU88Y942r6xIypki223deZar/bix4VYcJRGcXLLad
	 mW7tuc/BFU9/iagK+jIWhwD6u5hesbZ0AXcQOBjeIIgLLJUor+YiBxoNZaNOW+2UjsuSi
	 JcuXQFx6NhF8JJLKb0pBfaLwNy/WcuQZNydYtdCnMo8QfepAPqrDZiP9+WP//xCkEdN+C
	 Z9LpHuGd4VFac3hc5wutuItkwUmPuHE62D2URIVoKetCLPPylRFYzMltrnO2PP9RYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="GYzq/ZUH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90DD606A31D;
	Wed, 16 Dec 2026 17:08:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GYzq/ZUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E3321F01562;
	Wed, 16 Dec 2026 17:08:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440906;
	bh=gKiBcpLXPTz6ZnJyta/vrnyhnzlUwvZcFaTpuvZsKZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GYzq/ZUH2ADAV5zwa7b1Of1vdo103+blCrw9f9Q2xPPVPTAUGYzSaOt6k9Aop5vA8
	 vQ6lNVM60LWpwqSvc6TO/zJMb8aty2ODSVAosTB1QcepfyfdXcFXwjSJkC75rc9xia
	 NJfA4rRH/4ELzxkVJ63Fp9o2QWO2JVob14tOg8d4=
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
Subject: [PATCH 6.12 236/747] perf jevents: Dont encode MSRs with no value
Date: Wed, 16 Dec 2026 15:45:06 +0100
Message-ID: <20261216145312.200737221@linuxfoundation.org>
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
index 87cbbafb41e08..854ac355bf780 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -384,7 +384,7 @@ class JsonEvent:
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



