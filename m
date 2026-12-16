Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433496;
	b=FkKcDps2od0xyg5rS9bjBQ32Ky7p3XyZOTlRbTmDwzgv8QG/E5tfZDDVa3dTBM8Xdv19
	 waizIekefa+ExSGykM6s41A65/VyCoYYmXQo+6oyA/qWE1YEr9HJT/zJwwKgnvk1C1OWU
	 cO/kNAJ6bMmqRgWJiZBM2OZoHE8VJT6TDFzaI83DxaYPSQ0qcok67RIxsu8eGhYHegSSH
	 +uOjcc28zLKNQwRM6Oxmvb0lvpwvN5tCKe3qsD/sh6JkRwca8dioYog0jecByiZEW6IxV
	 MjIGcyd2om/BymZ5vZieWEQILSLXy0sgFk/RKjMTxVuOq2Ls1RBHtLDnBr7DnDXyEbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=k3bmQzjmMa44ajH5JD8N1p7zqi6brn2uLXy08DC8bec=;
	b=hWjL/GBZ4M7/MyChoiZhgbIMfzwfrxyI6VuUXS9PqkwuFSIzGfspAPW57y2SYwVm32Nr
	 6buNkUQ+v2dYobRRsVy4zXkJPXzWEP65HonjY49/nlttnC/qphEhH5BKAsMmqOOXnjT0e
	 OVs6mGGBwvjl1sTwNdRmwYaqrLpN1duMDDwe3n1iiAr1JFqYstvSG7lNOubyNj4x5RRk/
	 U+pdlgpvz15/1DN/YU13ugKQk0hlhS1KnbVnGp5T3AdtuS/abjm4j4P8pg+z/NupWstVw
	 rKjYzehfnPY26xdvQvkwmoNCYuMEWCRUIYVIUV90XdIe8kbHedQ0Db0pXJW8Tgm8xmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="dy/OtHVc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A06F4606A327;
	Wed, 16 Dec 2026 15:04:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dy/OtHVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE56C1F00936;
	Wed, 16 Dec 2026 15:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433496;
	bh=k3bmQzjmMa44ajH5JD8N1p7zqi6brn2uLXy08DC8bec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dy/OtHVcz/AAUD6cd4VsqUcqr7jwkUr5iJ2+td8gfoEhJcKb+1kSgNvajWe1SWd42
	 90zfngidZzk8g8p1HfFE7j/VQ5uRE+hiWFSUpJD6WaaxECJtvMtTDsRaf0wGwQedJh
	 6UyfQ9OGZJ2WkkuTRHBgcOiwmcNwjl3tsLb2weDE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Leo Yan <leo.yan@arm.com>,
	Li RongQing <lirongqing@baidu.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Ian Rogers <irogers@google.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Clark <james.clark@linaro.org>,
	Jiri Olsa <jolsa@kernel.org>,
	Leo Yan <leo.yan@linux.dev>,
	Mark Rutland <mark.rutland@arm.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0225/1124] perf kvm: Fix arm64 VM-exit duration accounting
Date: Wed, 16 Dec 2026 15:39:26 +0100
Message-ID: <20261216145348.138656081@linuxfoundation.org>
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

[ Upstream commit 4c673fe9d9c3c1fd8f3c0b37f06c816e60f4bb43 ]

Use kvm_exit as the start event and the following kvm_entry as the
end event for arm64 VM-exit statistics. Keep decoding ret and esr_ec
from the exit sample.

Before this change, arm64 measured guest runtime as VM-exit time.

Fixes: 1218838d68f5e9cc ("perf kvm: Add kvm-stat for arm64")
Reviewed-by: Leo Yan <leo.yan@arm.com>
Signed-off-by: Li RongQing <lirongqing@baidu.com>
Cc: Adrian Hunter <adrian.hunter@intel.com>
Cc: Alexander Shishkin <alexander.shishkin@linux.intel.com>
Cc: Ian Rogers <irogers@google.com>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: James Clark <james.clark@linaro.org>
Cc: Jiri Olsa <jolsa@kernel.org>
Cc: Leo Yan <leo.yan@linux.dev>
Cc: Mark Rutland <mark.rutland@arm.com>
Cc: Namhyung Kim <namhyung@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/util/kvm-stat-arch/kvm-stat-arm64.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/tools/perf/util/kvm-stat-arch/kvm-stat-arm64.c b/tools/perf/util/kvm-stat-arch/kvm-stat-arm64.c
index 018b0db0e6e7d..ff853ef68aa5d 100644
--- a/tools/perf/util/kvm-stat-arch/kvm-stat-arm64.c
+++ b/tools/perf/util/kvm-stat-arch/kvm-stat-arm64.c
@@ -36,13 +36,7 @@ static void event_get_key(struct perf_sample *sample,
 }
 
 static bool event_begin(struct perf_sample *sample,
-			struct event_key *key __maybe_unused)
-{
-	return evsel__name_is(sample->evsel, kvm_entry_trace(EM_AARCH64));
-}
-
-static bool event_end(struct perf_sample *sample,
-		      struct event_key *key)
+			struct event_key *key)
 {
 	if (evsel__name_is(sample->evsel, kvm_exit_trace(EM_AARCH64))) {
 		event_get_key(sample, key);
@@ -51,6 +45,12 @@ static bool event_end(struct perf_sample *sample,
 	return false;
 }
 
+static bool event_end(struct perf_sample *sample,
+		      struct event_key *key __maybe_unused)
+{
+	return evsel__name_is(sample->evsel, kvm_entry_trace(EM_AARCH64));
+}
+
 static const struct kvm_events_ops exit_events = {
 	.is_begin_event = event_begin,
 	.is_end_event	= event_end,
-- 
2.53.0



