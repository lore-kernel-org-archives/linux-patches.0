Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433504;
	b=DTBJfOqORZmQ9ZEiDQZs4Lvux2BLjxwsMS0VifniDN4zNfPMLsnI5077H7FT/FlbX9gB
	 R7MwFS/xyg2VGFzHxKsVslc00JuojCebmKUNSTXMKRCcLMTweLxp+hE5jqR+khvdXAXzE
	 8JKWjGyy03f9SNj/NUdKxQLc32Tb3G54HLELeLxqjcoMU8KfIOM8uTTxz/pif3mb+1vc1
	 CBRSfA8/Z6BmJXaPK0zLSPEZ4fjtT3Ejw9vAR9dCONgjIxGFeMJXVJNckJLgBAQm3kgWY
	 p/DWrQF8qZ1/FGjGI9OlaBLJabwwonKObR86WF28NQwMyZLKd8X8sMlDjCS1UiFvU+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433504;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k8Gvn6k37brIbjlt7ZA3YdoM/ZMBGkZi43TZ+755OFw=;
	b=1bm3Y7SDP2aEP6XbFFkmGfmog4tGRwTLJuv2rs5BC+1Wso+LZgzr+FhSv9M0riKgMgtq
	 eXUgeDyAHzBkispQBGcHXs/sz6wE9HaikFNwasGetyeHxiiFt5Ft/VPBroFQR19T/QykO
	 N0Si4qabMY+lSIvjGYLMFoiJtbHfjn7rPbeyE+t1QGINltkcSypsm0Pl5/fH6lWAwWmrb
	 gkFho500W4k1FfTg3xnciTsZWvR/7QofDkjZEckXH52M5QAmf+ZUpzzPiXP8MC8XRDYHj
	 +eP7Rn6kYmB4FDeP8ExI2sVk3mmODFCmuxFdgRfUExBAniC1yBvG8TY/mZ/9p4qd+9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="W98/VSNq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94912606A31D;
	Wed, 16 Dec 2026 15:05:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W98/VSNq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22C31F00936;
	Wed, 16 Dec 2026 15:05:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433504;
	bh=k8Gvn6k37brIbjlt7ZA3YdoM/ZMBGkZi43TZ+755OFw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W98/VSNqApGpg43q5kTpJwwfgX41n4Zn9bS1in08i/0boggHMgx/H4/Z9RwphYpRo
	 6Kq6CqsLbGSeQrZxg11OYthTDywS4Z93x9ldOPknw21FNokzVvtQhr/8YwYJZDBCSA
	 4EVOksrR6u/CkYpjAijcv4tqONlUsDROFdDc1PRA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Clark <james.clark@linaro.org>,
	Li RongQing <lirongqing@baidu.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0227/1124] perf intel-bts: Free the old snapshot reference array after growing it
Date: Wed, 16 Dec 2026 15:39:28 +0100
Message-ID: <20261216145348.189807569@linuxfoundation.org>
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

From: Li RongQing <lirongqing@baidu.com>

[ Upstream commit e48155a1bbf1a867d76241c66bac270aa0509dde ]

The snapshot reference array grows when a mapping index exceeds its
capacity. Its old entries are copied into a new allocation, but the old
array is abandoned when snapshot_refs is replaced.

Release the old array after copying it so expanding past sixteen
mappings does not leak it.

Fixes: d0170af7004dce9c ("perf tools: Add Intel BTS support")
Reviewed-by: James Clark <james.clark@linaro.org>
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/arch/x86/util/intel-bts.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/tools/perf/arch/x86/util/intel-bts.c b/tools/perf/arch/x86/util/intel-bts.c
index d44d568a6d210..9403681297c1d 100644
--- a/tools/perf/arch/x86/util/intel-bts.c
+++ b/tools/perf/arch/x86/util/intel-bts.c
@@ -299,6 +299,7 @@ static int intel_bts_alloc_snapshot_refs(struct intel_bts_recording *btsr,
 
 	memcpy(refs, btsr->snapshot_refs, cnt * sz);
 
+	free(btsr->snapshot_refs);
 	btsr->snapshot_refs = refs;
 	btsr->snapshot_ref_cnt = new_cnt;
 
-- 
2.53.0



