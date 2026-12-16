Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433515;
	b=sECm+sVOP/d1jCRKiCu1VlXufEYNLSE44b4cP5U8Sy1oFh5XBNCy10MpLh7sylxzra4z
	 vxAj3nmiNx9fRAXzDsOfM6VDh+zfpZOuVLNgRXjwhTlFJHCJJb14nTYxWa578aOsckWDh
	 BsKv9lcee75pPTmSUk0XqNJTqck2uPwAzuDuOuiBHdeiYp5AgBw1yKNkdPvmMA4dHDAXQ
	 Yx4UZUgAWx5+ONvu4QtR8WpNg79fx8vL3DFzBDjvOj7cur3tRK9RcBE3/Ceu6X8niZaq0
	 S1ewbqKtfZWhV+9D6jQVlcJEBNCbCp3eDfMw5Xy7VrtaQQIjlEh3y5QQ9B01l8j/7mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433515;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wRO1tYWhva0n+3ZED3aA0fVLXvJ0Ze3CmWOS5MkhFCA=;
	b=Jt+tqWOm4JYKPEoRMsgsFf9FmWkDQc4w3mcVEWatL6NxXIfqvGAnyzW1lECzGWvgnyt8
	 EZq144EOC8R3SdYE9RLU6qL8rZQC3dZojzLoGhsBmLPGSTDw+mObc9wG05u4NuohNaLVW
	 u9tjiveYPN3V65BKs2a81Wi1qmFpp9eX4bVtV0YcocCe/yDpB8TXPVmSfVoxVDRkyYPQV
	 SMCtxEkT4vIU6Io1nYLteUEgmPZHG5pfAgMemykDHI1crezvfd7tJLLCEolo6SHuj0HQW
	 d8e3wQoh5ROM+tslReac4DjXIdqVB+CvYrBfsw6b15SwzRnbm2tSn++fp6+nOSSl/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VJCV8kfN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81B6606A320;
	Wed, 16 Dec 2026 15:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VJCV8kfN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECD1F1F01569;
	Wed, 16 Dec 2026 15:05:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433515;
	bh=wRO1tYWhva0n+3ZED3aA0fVLXvJ0Ze3CmWOS5MkhFCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VJCV8kfNlfOURJW+22Jk/J+s0gyj6nfoYqOOfT21GVSl3pmQc9HpTYI7GtwKzRU23
	 bAkifdpE4K0n4y93X2sLX/QnxTDurur2oj3Zr1NDFLp6W63jRE4jI36y6vL4vU+7WK
	 G1AUF79KzPOYfWxzHGVW7COTI1iZKr5ywiATvig8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Arnaldo Carvalho de Melo <acme@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0231/1124] perf test probe_vfs_getname: Also look for the probe line in do_getname()
Date: Wed, 16 Dec 2026 15:39:32 +0100
Message-ID: <20261216145348.291308748@linuxfoundation.org>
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



