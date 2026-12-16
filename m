Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433518;
	b=dgQpYrXIIC3+0NZKSMslRFbJIh2eHYfWMbExRRdxQ2eYojJ4iA8AIYUkYera+hJnW+TQ
	 WOfER2m4q1USOeM1TUQNFSY+IXBQoG7zOKOceQ6i4DuTmslNTabnlsd8Ie4t7uTXOSEOx
	 MC+cN1r7MCb9fkUY+jyVb+Vrj+bkmWyr1dlP1ayNkMny4ZIBqB8iFXB6Tg1ISq6THhlP/
	 cYhFGz+AJEqkOiPWQcPdcElWo4nAPnALT+uJM3ydSGAN1hg+PMHulnie4/g4Fqczi9I9d
	 PU2EkFbNxSWmSJ+fWxLpoT49hroezKtZGnKXsEzGPs4lTgUdcGbrjlWUiqhC3Y3MT2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6kUzJgbCBHMha4pGyDm8PQjDHh/yTS0bJIL7fJeXqnk=;
	b=ZCrHOIfhpoM/bcnjOKrBxjtX7TRZAXdSOs9oQdP3S8GgRgxf80vlHcV/MgSzZPa+uVyw
	 3SU3v7ORZVYaXh5p1lbkUB6vCM9CK9T0VecomaFQAB9tsxwkPbEzC3A3A8Yuw2VgPGl7g
	 xsJz9hURttcpTdMcImWDUymbOOx+k6k/4S6rr7xX9Hc4E3INHvWBteK3ldkr9snLV3eHW
	 zvhgOps47Mk6Kb9m6s9RwFnDUQQNSSuvUaVlpbpUEOeoahXCKJ/WoVzjcMgPcaJxJ8yKe
	 wp0VLUhrMSm1tdDoys3DE0c3qcb30dQwBuFlIwGBw2FPby8eCTo4TJYCCOigm2djRuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tfFTxrT1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3C0606A320;
	Wed, 16 Dec 2026 15:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tfFTxrT1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE8481F00936;
	Wed, 16 Dec 2026 15:05:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433518;
	bh=6kUzJgbCBHMha4pGyDm8PQjDHh/yTS0bJIL7fJeXqnk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tfFTxrT1271g0SvTtrdL3UKW2YIx7+7/NsBUsiCR61RxombLJWgyFtclQul+KrPWk
	 f6wzs6EXVXr5Ba2XrV6Pdiyw7pWxOFE1uQ6eVQcvGHvHJzEOa1AFakEKhKVp1XSR4W
	 lh43kziVWDuAAX/wifWVDESq0sfzBPuloN90sXcM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Namhyung Kim <namhyung@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0232/1124] perf test probe_vfs_getname: Scope probe name to PID and make non-exclusive
Date: Wed, 16 Dec 2026 15:39:33 +0100
Message-ID: <20261216145348.315314691@linuxfoundation.org>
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

[ Upstream commit c7525971318aec314e037a9ac0006ecc072bd5e6 ]

The fixed vfs_getname probe name collides between parallel tests, and the
cleanup deletes every probe:vfs_getname* probe. Name the probe
getname_flags_$$, match it exactly, and remove it from an exit trap. Not
starting with vfs_getname also stops perf trace, which opens every
probe:vfs_getname* event, from pinning it.

Remove the exclusive tag from probe_vfs_getname.sh and
record+script_probe_vfs_getname.sh. trace+probe_vfs_getname.sh needs perf
trace to find its probe, so it uses vfs_getname_$$ and stays exclusive.

Reviewed-by: Namhyung Kim <namhyung@kernel.org>
Assisted-by: Antigravity:gemini-3.1-pro
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Stable-dep-of: 8e2287c5df74 ("perf test probe_vfs_getname: Fix missing debuginfo detection")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../perf/tests/shell/lib/probe_vfs_getname.sh | 25 ++++++++++++++++---
 tools/perf/tests/shell/probe_vfs_getname.sh   |  3 +--
 .../shell/record+script_probe_vfs_getname.sh  | 16 +++++++++---
 .../tests/shell/trace+probe_vfs_getname.sh    |  5 ++++
 4 files changed, 39 insertions(+), 10 deletions(-)

diff --git a/tools/perf/tests/shell/lib/probe_vfs_getname.sh b/tools/perf/tests/shell/lib/probe_vfs_getname.sh
index a4230a83bcae0..57a59ae7d4ae3 100644
--- a/tools/perf/tests/shell/lib/probe_vfs_getname.sh
+++ b/tools/perf/tests/shell/lib/probe_vfs_getname.sh
@@ -1,15 +1,32 @@
 #!/bin/bash
 # Arnaldo Carvalho de Melo <acme@kernel.org>, 2017
 
-perf probe -l 2>&1 | grep -q probe:vfs_getname
+# Scoped to the pid for parallel runs, and not "vfs_getname*" so that perf
+# trace's probe:vfs_getname* wildcard doesn't open, and so pin, the probe.
+: "${vfs_getname:=getname_flags_$$}"
+
+# The probes added, including _1, _2... for inlined copies of getname_flags.
+probes_vfs_getname() {
+	perf probe -l 2>/dev/null | awk '{print $1}' |
+		grep -E "^probe:${vfs_getname}(_[[:digit:]]+)?$"
+}
+
+probes_vfs_getname > /dev/null
 had_vfs_getname=$?
 
 cleanup_probe_vfs_getname() {
 	if [ $had_vfs_getname -eq 1 ] ; then
-		perf probe -q -d probe:vfs_getname*
+		local probe
+		for probe in $(probes_vfs_getname); do
+			perf probe -q -d "$probe"
+		done
 	fi
 }
 
+# A pid scoped probe is never reused, so remove it however the test exits.
+trap cleanup_probe_vfs_getname exit
+trap 'exit 1' term int
+
 add_probe_vfs_getname() {
 	add_probe_verbose=$1
 	if [ $had_vfs_getname -eq 1 ] ; then
@@ -41,8 +58,8 @@ add_probe_vfs_getname() {
 			return 2
 		fi
 
-		perf probe -q       "vfs_getname=${func}:${line} pathname=result->name:string" || \
-		perf probe $add_probe_verbose "vfs_getname=${func}:${line} pathname=filename:ustring" || return 1
+		perf probe -q       "${vfs_getname}=${func}:${line} pathname=result->name:string" || \
+		perf probe $add_probe_verbose "${vfs_getname}=${func}:${line} pathname=filename:ustring" || return 1
 	fi
 }
 
diff --git a/tools/perf/tests/shell/probe_vfs_getname.sh b/tools/perf/tests/shell/probe_vfs_getname.sh
index 36dc319eea0e4..c40e5f3f0825b 100755
--- a/tools/perf/tests/shell/probe_vfs_getname.sh
+++ b/tools/perf/tests/shell/probe_vfs_getname.sh
@@ -1,6 +1,5 @@
 #!/bin/bash
-# Add vfs_getname probe to get syscall args filenames (exclusive)
-
+# Add vfs_getname probe to get syscall args filenames
 # SPDX-License-Identifier: GPL-2.0
 # Arnaldo Carvalho de Melo <acme@kernel.org>, 2017
 
diff --git a/tools/perf/tests/shell/record+script_probe_vfs_getname.sh b/tools/perf/tests/shell/record+script_probe_vfs_getname.sh
index ce20663601dc5..16dbbcfc0e40f 100755
--- a/tools/perf/tests/shell/record+script_probe_vfs_getname.sh
+++ b/tools/perf/tests/shell/record+script_probe_vfs_getname.sh
@@ -1,5 +1,5 @@
 #!/bin/bash
-# Use vfs_getname probe to get syscall args filenames (exclusive)
+# Use vfs_getname probe to get syscall args filenames
 
 # Uses the 'perf test shell' library to add probe:vfs_getname to the system
 # then use it with 'perf record' using 'touch' to write to a temp file, then
@@ -15,22 +15,30 @@ skip_if_no_perf_probe || exit 2
 [ "$(id -u)" = 0 ] || exit 2
 
 . "$(dirname "$0")/lib/probe_vfs_getname.sh"
+# shellcheck disable=SC2154 # vfs_getname is assigned in lib/probe_vfs_getname.sh
 
 record_open_file() {
 	echo "Recording open file:"
 	# Check presence of libtraceevent support to run perf record
-	skip_no_probe_record_support "probe:vfs_getname*"
+	skip_no_probe_record_support
 	if [ $? -eq 2 ]; then
 		echo "WARN: Skipping test record_open_file. No libtraceevent support"
 		return 2
 	fi
-	perf record -o ${perfdata} -e probe:vfs_getname\* touch $file
+	# Name the probes, a "${vfs_getname}*" glob would match longer pids.
+	local events
+	events=$(probes_vfs_getname | paste -sd, -)
+	if [ -z "${events}" ] ; then
+		echo "FAIL: no ${vfs_getname} probe to record"
+		return 1
+	fi
+	perf record -o ${perfdata} -e "${events}" touch $file
 }
 
 perf_script_filenames() {
 	echo "Looking at perf.data file for vfs_getname records for the file we touched:"
 	perf script -i ${perfdata} | \
-	grep -E " +touch +[0-9]+ +\[[0-9]+\] +[0-9]+\.[0-9]+: +probe:vfs_getname[_0-9]*: +\([[:xdigit:]]+\) +pathname=\"${file}\""
+	grep -E " +touch +[0-9]+ +\[[0-9]+\] +[0-9]+\.[0-9]+: +probe:${vfs_getname}(_[0-9]+)?: +\([[:xdigit:]]+\) +pathname=\"${file}\""
 }
 
 add_probe_vfs_getname
diff --git a/tools/perf/tests/shell/trace+probe_vfs_getname.sh b/tools/perf/tests/shell/trace+probe_vfs_getname.sh
index 28d3aa8a9e332..ab13801d9e99f 100755
--- a/tools/perf/tests/shell/trace+probe_vfs_getname.sh
+++ b/tools/perf/tests/shell/trace+probe_vfs_getname.sh
@@ -10,12 +10,17 @@
 # SPDX-License-Identifier: GPL-2.0
 # Arnaldo Carvalho de Melo <acme@kernel.org>, 2017
 
+# Exclusive as, without BPF, any perf trace opens all probe:vfs_getname* events
+# and so would pin this test's probe.
+
 . "$(dirname $0)"/lib/probe.sh
 
 skip_if_no_perf_probe || exit 2
 skip_if_no_perf_trace || exit 2
 [ "$(id -u)" = 0 ] || exit 2
 
+# shellcheck disable=SC2034 # consumed by lib/probe_vfs_getname.sh
+vfs_getname="vfs_getname_$$"
 . "$(dirname $0)"/lib/probe_vfs_getname.sh
 
 trace_open_vfs_getname() {
-- 
2.53.0



