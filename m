Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387858;
	b=M9m1chDyoRdyB1KORTIcgW+7B0yUZHhAHsIPaDlIcmfGqIpQNMv8Jy5c/YvG8wtAPHYA
	 wC4MJvXF2LW2LjxJftgm7kJjYzSD47ekF25mAni5ivhVCPlffJCZ1MKkLV1Vy6rX0iom7
	 r1z/BZMVJ7TbwbP0gPKXOihjwSZ2/j71eqvACdbAbhbdEpsiJZIop2nMuqt74u6GOQV+N
	 kKpdyig7sZONPj275ophXtl1fTMEbzsR0myKxKlLTj3Y5yIxGCrRWeJJpPWh1ib+dLjom
	 5hZPYn7eHgmC8heU86UvQmh/Yu52c/KS91/BFxUP/2lUNQlzZwwVcQFY17QOH8NYRnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387858;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jyo2rNrYoojnrfaTDvRntlyqpqUQZ1HPvpyI34gOZ/c=;
	b=mbG8NbNTyBgePQei/nWi3CV1a0tyT9IcLbrHNga/6UTRUHKK2Q+QEaWEt3GSs9bIzm4n
	 SN8Znw8me1MpynTbUtq2/g/Pl0EcZFCK2ftzk59Ficv8DC3+JLl1YSSA0uhgnDjpLmJrz
	 +nC15tqGgI68UDxJ6I0wRnyjdEOyRBWXtWQm7d7TNURSGyJYJzYkrbVREaxrHTBdIDQg6
	 u1iYaRpnzPR3aQBeaCSRkwfU71D7LYeWw+pdZcd3EFtNmsMHCjWoCLNIZ1ZBfCr5kZMu2
	 V21wqxGJsVqX/uirIbStFAReYkqsLneuOCQjtH43gNV2vDeIspVDYrYGsy2a5yTl5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ynq0Lo3q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD04C606A322;
	Fri,  4 Dec 2026 12:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ynq0Lo3q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37FA11F000CE;
	Fri,  4 Dec 2026 12:37:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387858;
	bh=jyo2rNrYoojnrfaTDvRntlyqpqUQZ1HPvpyI34gOZ/c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ynq0Lo3qgg+PvnUDVGgbV3jlhsU+f0uZ9prGJubdzFCCj+y3asIRFvb+RLdQNMvqN
	 Ku2t0Ogm0ybMPFdRTIscfE5hIAplmoQbd6t4bc+5bYtcteXI8+hZDbJXVfcFNDwvsW
	 o7lCYi4Lev0SeuBHxBfuQNuwG31nfQY4kuVahb0o=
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
Subject: [PATCH 6.1 0387/1059] perf symbol: Fix symbol loading from libbfd
Date: Fri,  4 Dec 2026 18:58:38 +0900
Message-ID: <20261204100654.331292530@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
[ sashal: Moved the libbfd code's hunk into the older symbol.c layout, used old-style dso field accesses, and adjusted the test's dso__find_symbol_by_name() call to lack the idx argument. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/tests/pe-file-parsing.c | 2 +-
 tools/perf/util/symbol.c           | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/tools/perf/tests/pe-file-parsing.c b/tools/perf/tests/pe-file-parsing.c
index c09a9fae16897..0a9c08ee7db74 100644
--- a/tools/perf/tests/pe-file-parsing.c
+++ b/tools/perf/tests/pe-file-parsing.c
@@ -58,7 +58,7 @@ static int run_dir(const char *d)
 	TEST_ASSERT_VAL("Failed to get dso", dso);
 
 	ret = dso__load_bfd_symbols(dso, debugfile);
-	TEST_ASSERT_VAL("Failed to load symbols", ret == 0);
+	TEST_ASSERT_VAL("Failed to load symbols", ret > 0);
 
 	dso__sort_by_name(dso);
 	sym = dso__find_symbol_by_name(dso, "main");
diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index b434f2398df5a..2550f62e98d72 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1693,7 +1693,7 @@ int dso__load_bfd_symbols(struct dso *dso, const char *debugfile)
 	symbols__fixup_duplicate(&dso->symbols);
 	dso->adjust_symbols = 1;
 
-	err = 0;
+	err = dso__has_symbols(dso);
 out_free:
 	free(symbols);
 out_close:
@@ -1914,8 +1914,8 @@ int dso__load(struct dso *dso, struct map *map)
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



