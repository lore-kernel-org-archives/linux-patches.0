Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733139;
	b=VQNItdB5tJBiqRk6xT3VVNTZAFuKWHbXmxtZRLbS5HvsabAROyegNEwk2tyqATLGDmR7
	 alsoVwoTGgwBstchF1g30hRHQOYjjx8HGALW76WEyPsNvVZTRxxlF37jX68rQNm+uDcU3
	 mQblGM9X/t9edYdm1zbhvQvSyhtNjDiKe85HgHN7JYV1D2J1QvOSVQoKh1YNkU8gZF6F1
	 8j3MW+s9i7Nx9TyXR9Ilh6IBAA3WNCejr5gygQawQI4ns4nkRcP8/YAcJ33Df3OWtIJjQ
	 UvJmDE6ZrVNSsy8sGX0gP8o6sHaqGqzyuxnrZyrSt+tECXSPOShX0/ZWH4+dTsKVciQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tTLB+Qq3wGlqMo/Wzq5oiq3v+4BkCvlR8aoiyd6YFmU=;
	b=f0+pPutoYT//ESMok0Y+pAFFy6IJepq11MDMKoRRx2e3DO7TGuPtamM8dSVCnXHyw0Y7
	 Pqv/qDP5ScX4RJ2KZrVOeyBlVLPu5514TapnVVAWQbxU0EV1tqMmqcnmrMyBFG5+hC7nH
	 QBfxTyAtq3LEdQEkNLTIRQmJcObPu1WoMEDTBCl9pfjpm45JyMJT/rDBJBtnVmVtJdalg
	 RE9TFK3h3UbWvKImtc1pSpVHKpZDsfpQYJRSlMfLRvszjZPnGbEU37SKU9t6khumlG2tX
	 L48y1k7rHV/VohbFzXhHnLmYmzZbIUni4ERtN1JRWou1BQ22kQcoT4I5mH/M+4oX84A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TS+rrfGW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B619D606A32F;
	Sun, 20 Dec 2026 02:18:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TS+rrfGW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A061F000DB;
	Sun, 20 Dec 2026 02:18:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797733139;
	bh=tTLB+Qq3wGlqMo/Wzq5oiq3v+4BkCvlR8aoiyd6YFmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TS+rrfGWjmKaWbq1AA7EM8x3mbmWCD2JUvoxUqwyHhIybjAxzlfTKEgRjg1XxLMGi
	 /efYOxt2Es9vbA6UOE/X3RdGPt7T5RK1GcQj64X0Eybi01EE/oeAaX6rhBI1+S6QJS
	 frA18UDQ3bqgVo2t791Nx1gJ4iH/1SC2+fO7HB1pv3ffI8cc1K+GryrCCSEtpdsYQh
	 XtwqVyvm9KLNvUc9fVIKO11qwjfCc38JbyEentqu1DStHudI55n+MMpEm2HYPVADO6
	 d9fvaJcUCqAkUU6N30/iB39aYriyDVcaVbFBKheoZDSILzfJLycvLoJB7DPAH08Tas
	 Tetkyq4AMAZDw==
From: Sasha Levin <sashal@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	James Clark <james.clark@linaro.org>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Ingo Molnar <mingo@redhat.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Gabriel Marin <gmx@google.com>
Subject: Re: [PATCH 6.18 223/986] perf test: Add inject ASLR test
Date: Sat, 19 Dec 2026 21:18:26 -0500
Message-ID: <2026-12-19-1-daily-reply-0013@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAJ6M-TnOvnnf3Nnw0PUzd+Lvd+ddAO_xDa9bSxWSnADfFZzrbA@mail.gmail.com>
References: <CAJ6M-TnOvnnf3Nnw0PUzd+Lvd+ddAO_xDa9bSxWSnADfFZzrbA@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 10:41:09PM +0000, Gabriel Marin wrote:
> Could you please drop 190c45463844 ("perf test: Add inject ASLR
> test"), 5786fa53dc7a ("perf test: Skip failing 'perf test aslr' test
> case"), and the tools/perf/tests/shell/inject_aslr.sh hunk of
> a9aa5c5e40d9 ("perf test: Remove redundant shellcheck source paths")
> from queue-6.18?

All three went out in 6.18.69 before they could be dropped, so I queued
reverts of the two perf test commits for 6.18 instead. The revert of
the inject ASLR test deletes inject_aslr.sh, which takes the shellcheck
cleanup's change to that file with it; the rest of that cleanup stays.

-- 
Thanks,
Sasha
