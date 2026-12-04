Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385076;
	b=w8I/3u1SQb9+WM3F2sJ8qxkHVFYbsusCOdDZv2KJ6s929B0+E+iKKxoYGrFvtopKXj9X
	 NqjAL2YT36UhQ+liKuo0d2Od9mN1n4/Jt4qzYPYWML7NRfRVkY9851kQYtyrDr2POcEtq
	 tZq3diOAcmNZua/s66uXBsmJl7R43B+gbSpkjUIxTx2QStwvM/hig/bhXqF0sYatIRFZI
	 jX0h+vFlD5xDiE4u+6Dqqp6918MLx0HXUsRbZ9rOgSBJcJtFnkb8ue8Rs767sLCq5qLr/
	 HaFbukPu9GGkhY4i7LF2duXy6v5nvegPHj6HA+37fY3hMJyzgNoy7shZG0zPfsfmAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385076;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UfBZY897NKywgK6goqstoGOprOWspO11SJ9No6OjqmA=;
	b=WgHM9tqd3arhy7We8NEHENywEKGPtM9DlMxsh5/JO2ZydPY+R0MeR9n4PFrKXAFat+jC
	 EqCN2cwlYyTTot7GVeIacF6Lz2tm3CSMGnn3oA9xHug9cwh/hR5vAj5UuhuLUQm0gDXci
	 tm1YeJG7AJoWb6rPstTkZmu9rN32o5u2oELeCillcVB+QccbJBf59LRjJ4gcduvf9Whwx
	 kE85iYomD1//9ciQlNFBYYH8Cib9xYhe//M8xXQrI3UTsH4aRKhrsYEAH6ZOPM3bNT54n
	 jnhFehUu/+7OWoAhOo/mBabaYOnbI5oamnuE8afqNYqgHJ0ftMksJnptOOxLv/ZDmvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D6HFpstS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6058B606A322;
	Fri,  4 Dec 2026 11:51:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D6HFpstS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A781F000C2;
	Fri,  4 Dec 2026 11:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385076;
	bh=UfBZY897NKywgK6goqstoGOprOWspO11SJ9No6OjqmA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D6HFpstSrr4RC3CY5VC3AY5vJxnMrtb/2q3DyXfGTzwUgVuOSiigt/aKIk0Wcqvx9
	 G4vtWBbQxUROJ8ph34VGey11t6Co2ioYthHwU92PMv0/lPJzAmjytld07uWSmU0fQZ
	 poRwW4qwfvnTXQIUAsHXSQ4Uj7QtfXPc995lNIcQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Remi Bernon <rbernon@codeweavers.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0407/1167] perf symbol: Fix symbol loading from libbfd
Date: Fri,  4 Dec 2026 18:57:14 +0900
Message-ID: <20261204100712.624692324@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Namhyung Kim <namhyung@kernel.org>

[ Upstream commit f814d9e6cdbef6413a72d6dd6d5e4e79e815cf44 ]

The dso__load() should return a positive number (number of symbols
loaded) when it succeded to load symbols.  But dso__load_bfd_symbols()
only returns 0 and it's hard to check if it actually loaded symbols or
not.  Let's return the value of dso__has_symbol() and check it in
dso__load() so that it can return 1 for success.

Closes: https://lore.kernel.org/r/sashiko-outbox-162540@kernel.org
Fixes: eac9a4342e5447ca ("perf symbols: Try reading the symbol table with libbfd")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Ian Rogers <irogers@google.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Cc: Remi Bernon <rbernon@codeweavers.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
[ sashal: Moved the libbfd hunk into symbol.c (where dso__load_bfd_symbols() still lives) and used direct struct dso field access instead of accessor helpers in the context lines. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/tests/pe-file-parsing.c | 2 +-
 tools/perf/util/symbol.c           | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/perf/tests/pe-file-parsing.c b/tools/perf/tests/pe-file-parsing.c
index fff58b220c07b..69060aa1a62a1 100644
--- a/tools/perf/tests/pe-file-parsing.c
+++ b/tools/perf/tests/pe-file-parsing.c
@@ -59,7 +59,7 @@ static int run_dir(const char *d)
 	TEST_ASSERT_VAL("Failed to get dso", dso);
 
 	ret = dso__load_bfd_symbols(dso, debugfile);
-	TEST_ASSERT_VAL("Failed to load symbols", ret == 0);
+	TEST_ASSERT_VAL("Failed to load symbols", ret > 0);
 
 	dso__sort_by_name(dso);
 	sym = dso__find_symbol_by_name(dso, "main", &idx);
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 18556b7a76563..11afce318f89e 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1646,7 +1646,7 @@ int dso__load_bfd_symbols(struct dso *dso, const char *debugfile)
 	symbols__fixup_duplicate(&dso->symbols);
 	dso->adjust_symbols = 1;
 
-	err = 0;
+	err = dso__has_symbols(dso);
 out_free:
 	free(symbols);
 out_close:
@@ -1866,8 +1866,8 @@ int dso__load(struct dso *dso, struct map *map)
 		if (nsexit)
 			nsinfo__mountns_enter(dso->nsinfo, &nsc);
 
-		if (bfdrc == 0) {
-			ret = 0;
+		if (bfdrc > 0) {
+			ret = 1;
 			break;
 		}
 
-- 
2.53.0



