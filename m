Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438128;
	b=gWdtZk8JBS7OVht36+JYjw6Xbzgcq1yh1GovTN9dCqrnxSxl8Iw1NwDhySo7Vcpt5n/L
	 wIJQw6e5tov+JQIPomKlHvz+JR9SnDuVuVhiCEytPwAF2Mu6vCaxtgz39cIGF3oOlZ6GG
	 LgVLn2nYCeOBpdEwzpxfHODynq/mXujJoXgW4esVrgRtgbmzKad8K3S6NVA+yERQe78al
	 t4zOGYvuO99Pk3i3cz2XiDjmyWfCyg/2oqUKiDW2d7bTeRo6CeVH8bj4C1ANZbNQYhTQN
	 OKsQwE69daCskHq0OzeqPUh581d1L+pr33XDq484Ie/g5Q0l23zPUtgrg1jVJ1KzgCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B+cTv/WhryDQH7RtIwj907FcVP7Ca9A+s8c+x3obgwk=;
	b=POZuLGcz0RxYjrgCejkP8zBiUsHeSbuW21zONj5iwKMhxP/cBfPJOBAXKqtOx6uxhV0J
	 sBt9wOAOF0+yxYvde9BD/UVQy1+kc0hDnzMSDIACzf4vceWppWfyC9uOVuHHT+fz1Z+zp
	 xVuhQsfDOjYvFzguw7K6GtlDzmQ1jttxwpvfVXqZoH6+k4GPYPVY/nmk1/bzTbSqsNiVM
	 WgodgmTOGNg28VuAll24Y1dIjfxuRbr9uart32jdzBf934AVOIsyVr67UWE14LGCDGWZc
	 T0PIoqn0VCP+2GO3iGLWsEbN1cAo/1Tmg4nItFsXcQSRgQY7sJnhhei6AT+XItdFszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Kf/GdanQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F6D2606A32C;
	Wed, 16 Dec 2026 16:22:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kf/GdanQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730471F00936;
	Wed, 16 Dec 2026 16:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438128;
	bh=B+cTv/WhryDQH7RtIwj907FcVP7Ca9A+s8c+x3obgwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kf/GdanQvOi/TaTMVqGQy4NLRoB3si2FJLqfDGzlI8Avw3kws8FI7I5UNq/e+vcav
	 TzbGnohskgVaZZRWVmv3VYB6Ms0+bf3rJHmaj+vmCDB3FrkBNnnPLmVe6KGMTXJQln
	 5BaqZ3B/Gz2iwiqzh8LNDWY+zb4U4BuVNAzUPbx0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 225/986] perf test probe_vfs_getname: Also look for the probe line in do_getname()
Date: Wed, 16 Dec 2026 15:41:24 +0100
Message-ID: <20261216145334.842708484@linuxfoundation.org>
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

[ Upstream commit 7619d7e8d2a79a587d7f3bf0fc31e15e75bd4f96 ]

Since commit 9fa3ec84587c ("allow incomplete imports of filenames"), in
v7.0, getname_flags() only calls do_getname(). None of the lines the
vfs_getname tests search for are in getname_flags() any more, so the
tests always skip. Fall back to the initname() call in do_getname().

Assisted-by: Antigravity:gemini-3.1-pro
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Arnaldo Carvalho de Melo <acme@redhat.com>
Stable-dep-of: 8e2287c5df74 ("perf test probe_vfs_getname: Fix missing debuginfo detection")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/perf/tests/shell/lib/probe_vfs_getname.sh | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/tools/perf/tests/shell/lib/probe_vfs_getname.sh b/tools/perf/tests/shell/lib/probe_vfs_getname.sh
index 88cd0e26d5f67..a4230a83bcae0 100644
--- a/tools/perf/tests/shell/lib/probe_vfs_getname.sh
+++ b/tools/perf/tests/shell/lib/probe_vfs_getname.sh
@@ -13,6 +13,7 @@ cleanup_probe_vfs_getname() {
 add_probe_vfs_getname() {
 	add_probe_verbose=$1
 	if [ $had_vfs_getname -eq 1 ] ; then
+		local func=getname_flags
 		result_initname_re="[[:space:]]+([[:digit:]]+)[[:space:]]+initname.*"
 		line=$(perf probe -L getname_flags 2>&1 | grep -E "$result_initname_re" | sed -r "s/$result_initname_re/\1/")
 
@@ -28,13 +29,20 @@ add_probe_vfs_getname() {
 			line=$(perf probe -L getname_flags 2>&1 | grep -E "$result_aname_re" | sed -r "s/$result_aname_re/\1/")
 		fi
 
+		# Since v7.0 getname_flags() is a wrapper around do_getname().
+		if [ -z "$line" ] ; then
+			func=do_getname
+			line=$(perf probe -L $func 2>&1 | grep -E "$result_initname_re" |
+				sed -r "s/$result_initname_re/\1/")
+		fi
+
 		if [ -z "$line" ] ; then
 			echo "Could not find probeable line"
 			return 2
 		fi
 
-		perf probe -q       "vfs_getname=getname_flags:${line} pathname=result->name:string" || \
-		perf probe $add_probe_verbose "vfs_getname=getname_flags:${line} pathname=filename:ustring" || return 1
+		perf probe -q       "vfs_getname=${func}:${line} pathname=result->name:string" || \
+		perf probe $add_probe_verbose "vfs_getname=${func}:${line} pathname=filename:ustring" || return 1
 	fi
 }
 
-- 
2.53.0



