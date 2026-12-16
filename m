Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444618;
	b=TGaKxPbso6X3q+gn/RVsMfH+88vqQI62kGFsk+8B1LR47ySLYcunZV7E/oLFIPp5EJE4
	 q/Z79COVru5UpPm14xp2pxGfsFtbCngomJeLJ//EK9XIqcIKIECl+7hfHYBTJncByS/qt
	 RIVdueN2iMDgJgyZuCa7dK4wdHK6VgGQpcu67MeO7yF1rxjz4uapVEK122DWPSpd0SlW5
	 ihH5kXCCET248X4VURbhtG5OfTybF1gfzMhFcB0tnhPB+EDr8lSGVe4KpauPW322jW4Qo
	 BactjHMU2GlHFCSaAf3cMTo5pJBqzE7opiJqoZgygoRAAIKzw/LapeSaaUDUjG8QHdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D2ZTS5kRqsQoWgO9olDhALOzKzFTrImIitAjxr7L14I=;
	b=guXHdQZenGB4g4mzTmDFB5WXQAuC7J20Zc3OSTcpjIruimF01muGkJNwTMliMJdEBKPV
	 vPEgQ6cgt0anYzaiAUruhcQctHru1iVTdIM6GK4YeNL1F6iFWHPrFZqUAlP+HVHkK6s4o
	 DVSk5Ws9tw9TiRyXhFwwVNeG+ccofgtyaNXi6LBp0OvLKZwHBFwvOjq7IvjUoLAviQG8z
	 ROLJRZweGLNlVdwC0gcoNL3k1KjC18rzJNikafhpVfKD5sKi2HGkNFUyrzI2Z4T7TDAK+
	 MVQM1xiywLv+/y/4aFoO0Le9fuZtjmAPF/pCMCwNplBZPqrLN1dcrEXksCm6yIOpOHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CIkyqCo2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA537606A68A;
	Wed, 16 Dec 2026 18:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CIkyqCo2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FC071F00936;
	Wed, 16 Dec 2026 18:10:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444617;
	bh=D2ZTS5kRqsQoWgO9olDhALOzKzFTrImIitAjxr7L14I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CIkyqCo2TGiKuLoLwA2UgCEjPrMBF2wHhZ/EpfYmdwARb+nAaYcoMdc+bRtGqHdfV
	 a3wL14aai9KPC5Os0MGn7kXh7gluIWSW8J0pChyhDXJZXwWbn6E/jrq+YOI315Al3j
	 lPemajsNRWIYgR8fAUTJVTOmmyl972NTCozpYUHo=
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
Subject: [PATCH 6.1 173/540] perf jevents: Dont encode MSRs with no value
Date: Wed, 16 Dec 2026 15:47:10 +0100
Message-ID: <20261216145250.942173682@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index 0daa3e007528f..70116fc4002cf 100755
--- a/tools/perf/pmu-events/jevents.py
+++ b/tools/perf/pmu-events/jevents.py
@@ -291,7 +291,7 @@ class JsonEvent:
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



