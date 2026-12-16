Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438094;
	b=Keo17nYHbc8bm0O+9lVpFU8VVwULDMc7oTimSrU44X9nybMYKlTHrSh78wljJlkOMc9J
	 wwiZE+3Cgk2A6P+/ou5AcMMrBAsxAmarvLL299zCDuDIxq3XtfOB6/fKnLGo6tbKhhZ3o
	 GJ1QYa6g5Ru3+zZaMrv5gB5yqlqKoaY+XR0gfjIqzllDlglbGlJ6uiWM47Pe/jMaIBAya
	 vz5XtbqUc6qPiOO1F1gsPAP7oCtPxHakl82z5hp3+gikPf+KFcJUnDbMGoV4McARWAgOw
	 /5vU0sJWMt8x1zzi86qmIRBwn9I94QK7twNLK3RbdcxgL4Cz2imT3CYucRvqqOFx/fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438094;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/2CElzQH4qvfZ+36ZRTmWdW0D4cLQE/cj/Jo/PAjAM4=;
	b=bHMafVdJftV7YtSOnL5PTFyt8Ys+5PKVOLlq42/l9xaXPkWNB7jAvNuIl/TP3puu+6US
	 myVw48h5pJoflrpXXChlEUMQ5/F6nMtKcvX+Z3s5c4p8FwwP0bdjjEzU++/VScWRwicdP
	 deg1OeiOf3Wgd+Qoe0O1DoItNYzllU18wlycCBdqtaEue8w3KOE+wRQz3ur/p3PXZZCy+
	 n3Yhe1W9jSTCxDlSGX6hO/dYkkziEK2Ctp+4r8n3zr5X1b1PzcakSuFNhg1fs5qyKPz4B
	 BbEhhGq7Ka/LEF77qFzL2AJuxqNcarlRoX8IUlH24gMTnLneLh9XEVvwJ99zfDEY/8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pyYSiZqI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1197606A320;
	Wed, 16 Dec 2026 16:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pyYSiZqI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BA11F00936;
	Wed, 16 Dec 2026 16:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438094;
	bh=/2CElzQH4qvfZ+36ZRTmWdW0D4cLQE/cj/Jo/PAjAM4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pyYSiZqI/v/h4c24DVks2EPszeNmDncAEqNjzgOvLcQyPz6sVBSVt4nlIShaOCqvt
	 PdC5R58tM+9YYT0AWbKdyZ0TgJqhLZkz3Pi6tAkh7YhVgIR1aPWKsZaxk+BeFyGdKf
	 Kk0RNJhk9KkhLR+TjAGij0ChMOU1SBTzWJJFZoa4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Namhyung Kim <namhyung@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 219/986] perf test: Add test that command line period overrides sysfs/json values
Date: Wed, 16 Dec 2026 15:41:18 +0100
Message-ID: <20261216145334.707234873@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit 081006b7c8e19406dc6674c6b6d086764d415b5c ]

The behavior of weak terms is subtle, add a test that they aren't
accidentally broken. The test finds an event with a weak 'period' and
then overrides it. In no such event is present then the test skips.

Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Namhyung Kim <namhyung@kernel.org>
Stable-dep-of: 8e2287c5df74 ("perf test probe_vfs_getname: Fix missing debuginfo detection")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/tests/shell/record_weak_term.sh | 37 ++++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100755 tools/perf/tests/shell/record_weak_term.sh

diff --git a/tools/perf/tests/shell/record_weak_term.sh b/tools/perf/tests/shell/record_weak_term.sh
new file mode 100755
index 0000000000000..811b00ffb47a1
--- /dev/null
+++ b/tools/perf/tests/shell/record_weak_term.sh
@@ -0,0 +1,37 @@
+#!/bin/bash
+# record weak terms
+# SPDX-License-Identifier: GPL-2.0
+# Test that command line options override weak terms from sysfs or inbuilt json.
+set -e
+
+shelldir=$(dirname "$0")
+# shellcheck source=lib/setup_python.sh
+. "${shelldir}"/lib/setup_python.sh
+
+# Find the first event with a specified period, such as
+# "cpu_core/event=0x24,period=200003,umask=0xff/"
+event=$(perf list --json | $PYTHON -c '
+import json, sys
+for e in json.load(sys.stdin):
+    if "EventName" not in e or "/modifier" in e["EventName"]:
+        continue
+    if "Encoding" in e and "period=" in e["Encoding"]:
+        print(e["EventName"])
+        break
+')
+if [[ "$event" = "" ]]
+then
+  echo "Skip: No sysfs/json events with inbuilt period."
+  exit 2
+fi
+
+echo "Testing that for $event the period is overridden with 1000"
+perf list --detail "$event"
+if ! perf record -c 1000 -vv -e "$event" -o /dev/null true 2>&1 | \
+  grep -q -F '{ sample_period, sample_freq }   1000'
+then
+  echo "Fail: Unexpected verbose output and sample period"
+  exit 1
+fi
+echo "Success"
+exit 0
-- 
2.53.0



