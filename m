Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433523;
	b=KaIvDuk2UF3BHrL3/IxOG8epV27tPPg7Wn/hEkRIsnCl/pZpHcPDuIokAUQLf+CbanM+
	 t4l17VvzNvzhfQhfq/l1FkwD9nCBYdSZu7S0a3qIBwZTjyi1If1HViNosh28ykP9l79IC
	 Zm/ZhnlnI2kxZIKeau3nKqhYr6gjOFaYIv7H0N0vD5VLCY4eYCecxjDAyZ6bOhsIJD7C0
	 kDJVBHPhnx+KnE9HrqrqGLXVexUEahClZA/cWeOBwS+oNQu6B5mbE9YXlYoVHNcv1jvv7
	 pq1zsdL1jNrz0NQYrcX9xK9Ad34CKZPCqtT+VnfffdD3pgMomvmJ5ukEHA3T0tXuh8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433523;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=901x09KHeQD3p4T6G8L77gG/1xI60AWB5pPELsQ+X2Q=;
	b=cmmJSG6HmzEokHhZWTxIbX03rUafREEYMau1wjt+jXYX4/LdDIzE77ckRl3409nQLly5
	 O5lMqQ1cgOyjo4incDPN27c3JTMbMdt//taskIl9uBx2TkDPk/xbFpObXQ7Lc4pS8mMXu
	 n2ZyZVZON+yGEmgvx/mw++Zasf2aXm2Dzl1GTvx96E+8fN/60i/lsYxj9lIQNXVokJKWO
	 SRdJ2KuKTWDIbp6pqTvfgHLhSmtV3Da+aACZxqCPFJZtzjfqXC65ICaoVo69b/EsHZUb5
	 fbTn+odAkXMCuKISjixSe6rMjo7STfbC2Dh+9zUlPDqxPHCEX597CZYdcyn7rsRQ47g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dEt6qNGq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB77606A31D;
	Wed, 16 Dec 2026 15:05:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dEt6qNGq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3288E1F00936;
	Wed, 16 Dec 2026 15:05:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433523;
	bh=901x09KHeQD3p4T6G8L77gG/1xI60AWB5pPELsQ+X2Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dEt6qNGqttUeGGz8Bp4NBwSFhgCyzNiHxffVx3Rl6xw63KBofrxTI/5HVkFY/KbtP
	 uQPBkJjE2ITSdpnVcx7SHMyBEkldmkycWNELpBvjtzckCe2CP7HYpTpaDW6yvut/2c
	 848NB8FeasZZ7/XEIlL9PwNbQcYuJ42ROUfgqwqs=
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
Subject: [PATCH 7.3 0234/1124] perf jevents: Dont encode MSRs with no value
Date: Wed, 16 Dec 2026 15:39:35 +0100
Message-ID: <20261216145348.361019773@linuxfoundation.org>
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
index d81fe6757915a..a7b174fa6385a 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -407,7 +407,7 @@ class JsonEvent:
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



