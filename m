Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387861;
	b=LB0ewo6rE+AWEitdmTibgrXXnlhe0DWnKxbW9oRlzKPt9R2MmocHx54f28GZOdea4sTr
	 xuK/1oPu+uwYBFLt+GrJISn47wYaJdMylTo1RVuo60bPfqoQJGTL0iNpyhjcv+Qzr/oxi
	 i5ave2ZDoCWOXD6ChSHkNZFIexyaJ5z5IJuSXiDQ8iqq9MHtJxwVp8k7mGmWNprs9R9Mg
	 ++ELaAVCbP+onvUZ+7oV964uY0XAkrjmH6R6+8yuvVPRXx/Kn5MOAgfx+HMLFM7GKFJ+6
	 4Ck/4yvtIwMmJpATHVSVQ0J042wgnDULWUWZ6x9AaMSGGfrUUGgrf0RqGFLwgHwQ9BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387861;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H2tGr7o+ZJcLffUp6Qc6Z2nNaRG/o7gGU7hxRX2KmNA=;
	b=dsBljgm0kPBh68Cp2XzHDi6J3rHQ4Bzn8TZUje4b7+54KDAIG9jFr+b6amBFT/lP+H5U
	 xhpKhNipFPbq8xrI5yeybmnb3HfFCxrL6kgehXr6Hb8a9QUaPYlBw0teHAiK2jGRJ4qTk
	 uvaFzVJavFctRjLNQ7Su/BdVDn53sUy9fIxklYTYaxScUpkdV4N43x9vujdFNDthSn8y/
	 Fof7Fhg7Sw/77SsM9Scu/FhHi1YBZYgnt9hPL8jSfr2oP6+kPklkg8ysu4q5iBd4g+JhR
	 9gs6JEuDsHoVeEueXbi6xoZtlzv6scYigdMKkPB+bVl0tlMbnVoJ3kBgDd7IHsoVjOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bbCAsKZ0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211D9606A322;
	Fri,  4 Dec 2026 12:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bbCAsKZ0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762241F000C2;
	Fri,  4 Dec 2026 12:37:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387860;
	bh=H2tGr7o+ZJcLffUp6Qc6Z2nNaRG/o7gGU7hxRX2KmNA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bbCAsKZ0cQ/6VudJA9o67NGzAkR+zfCoU8oasCz6Dw54SSgMWjdJ/JEHIAIzpXNik
	 +c2NnAZtbzNv8lv+NJ59HGsSwC3PikfngAAmwyybxcTGG2PoAV1MQ9X2poIe5q7H6L
	 ii2LahkQFW/80i1kRHiM3fRX3o6NDbnpxtLDjWJY=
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
Subject: [PATCH 6.1 0388/1059] perf symbol: Add missing symsrc__destroy() for libbfd
Date: Fri,  4 Dec 2026 18:58:39 +0900
Message-ID: <20261204100654.357963379@linuxfoundation.org>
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

[ Upstream commit 35477b351e6a697c85dc7d37e5081621889f8e40 ]

When libbfd loaded symbols and there's a pending syms_ss, it'd be lost
or overwrite existing symbols.  Let's destroy it before breaking the
loop so that it can safely return from the function.

Closes: https://lore.kernel.org/r/sashiko-outbox-162540@kernel.org
Fixes: eac9a4342e5447ca ("perf symbols: Try reading the symbol table with libbfd")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Reviewed-by: Ian Rogers <irogers@google.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Cc: Remi Bernon <rbernon@codeweavers.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/util/symbol.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/tools/perf/util/symbol.c b/tools/perf/util/symbol.c
index 2550f62e98d72..ee984bb80f6b4 100644
--- a/tools/perf/util/symbol.c
+++ b/tools/perf/util/symbol.c
@@ -1916,7 +1916,7 @@ int dso__load(struct dso *dso, struct map *map)
 
 		if (bfdrc > 0) {
 			ret = 1;
-			break;
+			goto out_destroy;
 		}
 
 		if (!is_reg || sirc < 0)
@@ -1969,6 +1969,7 @@ int dso__load(struct dso *dso, struct map *map)
 			ret += nr_plt;
 	}
 
+out_destroy:
 	for (; ss_pos > 0; ss_pos--)
 		symsrc__destroy(&ss_[ss_pos - 1]);
 out_free:
-- 
2.53.0



