Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438087;
	b=3Hp4xKbtE1X9f2BSd9OszNv4IOuFEyOa6f+INDRpKsOSgqOc48kXbX+ZNS14W9orTnO4
	 o1crMRwBY6hgdIbbOB/LdZylTvFlhPmNFwymmm3aKnNEnhC288dFHcnGjU5IWwO+KTWa7
	 90o5ChXV8nORXrP2ETe5zvcqxgflkDIB8qc463unCOBJlk7eVHlHoYZAsnj55w7AJ60Er
	 FyI7mr0JlZiacnxMC4Y5TT57T7v/Y0FktUjNgjfOA9ks97MeGTXyHpYgCv8dDIQXx9/20
	 3R1o9B6RtnXWBzpPdf8Q0A3Dnt/AvN3IvQwdxVdqL1O28xBDKvTHpR2N8onqK9Z1cgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438087;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b18aIkdO0X5gCzj4nR9l4uKsDi0G8+LH6sC1O/eOdhM=;
	b=sbIs8gzXQ7tVykEdIMCWoHzSzvmjPuWZVLDOxbVTOJoxScVElGVWIy2PPm9h1n+gtDfV
	 6zj+Q6T7rUhe6Hhsji6mFHe/Xpm20vMuSIijfAyj3oZ3an7SX9MckwFU29dpTqVMfnCIL
	 m05YI+EWDT6DUHXKptXKlC87gkqpEoREUmDZ1duadA1rpTliNKUzSIrfkPPv7p5xEcFfw
	 HU5gql4yIJDKrqso/uPniCyDGsZ0nxdvbM/BxG0G/B4K7X1MCRIS8Xh4hbMnQLdT5/PxL
	 n67agxkaCt4MmeF//6OEspKdvxQAvhfP+fr2p1pKlR449JktheFfj4eoWI2glYCUeEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hLxCsBja;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F119D606A31D;
	Wed, 16 Dec 2026 16:21:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hLxCsBja
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17EE61F00936;
	Wed, 16 Dec 2026 16:21:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438086;
	bh=b18aIkdO0X5gCzj4nR9l4uKsDi0G8+LH6sC1O/eOdhM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hLxCsBja7t/WOSbrPLW3RG0RfFTAgvcgYUupbtxPJmbDxsF67EUb8A1SNpditFaW0
	 YAVE3HPd6naL8Voafp8mh/sJjpXp/tN286dlEt8Zmo05NrY7iVFYMjk9WNeZBgsUcc
	 puNfVe2rkzAey6v3x/TQb94PVtgBBm152r+F8XdQ=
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
Subject: [PATCH 6.18 216/986] perf intel-bts: Free the old snapshot reference array after growing it
Date: Wed, 16 Dec 2026 15:41:15 +0100
Message-ID: <20261216145334.640822917@linuxfoundation.org>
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
index 85c8186300c8a..b356de2c2e487 100644
--- a/tools/perf/arch/x86/util/intel-bts.c
+++ b/tools/perf/arch/x86/util/intel-bts.c
@@ -295,6 +295,7 @@ static int intel_bts_alloc_snapshot_refs(struct intel_bts_recording *btsr,
 
 	memcpy(refs, btsr->snapshot_refs, cnt * sz);
 
+	free(btsr->snapshot_refs);
 	btsr->snapshot_refs = refs;
 	btsr->snapshot_ref_cnt = new_cnt;
 
-- 
2.53.0



