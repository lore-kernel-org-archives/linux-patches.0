Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869310;
	b=TylAdp93OTY51Vge+LbWzHgeph2rzy+2javqQiJ2faCjRSPLTpEa6wgjaXgphGAdkteY
	 ohuMNck7e01CHQpdxBYXR1mkD4RV+o1MXgV8z7xalQ+KIr/z5dnq1yLPf+Nvbwi/yBDh6
	 g6GyxnYlbgY7d5WbUavU+SyYfzFRxGzQoWqRlaEGIZlCtUuISCK5pvfZz58VjhChi2pcX
	 5/l0DPzdYfC67AU2y0QqUfUeP6brVtjnz/hj5e2vpZXahsN4thX7aYBLLOjh9UHEmqWYX
	 JyuqDnNAeWL9P90q9WYfYkoeb+LQQ3npcL3GQ2p3pghk4RWZUzsGsNxx1kEdfBD0AhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gfoztyizwC6Ji/YRreFyMg35xoDcfLI35AASr6lmPeI=;
	b=Qy0VYFPzBZbbSE+/xT5tv5C/THbZ8tlESiihTCwJg7ZmpTpqqQGNSNr17h/qtkEo/R4N
	 hCJ+Kk+6jDkfJz+gR/yYw3wdLhaws3IyoSRmh1A9bM3eIuelqVyjS4oY4JS9tHqkTz139
	 ZDFJmoqq6DacxWPmqvn8USg7B2os0l1ZrkG7gt10sBhswh2uUgKubYvtdorKEX5Ls2RPh
	 MeiWsYE8yPXg5wfQSUxxGL8h08ljnbKjPbLikLOlHtSm3tuhzGHYKNkmEUNqKNFpfTG5w
	 CQY7BU1eEiW8XidpvKs8KkvdM0rhTocDl6rHUNaEukkc5U+H/zgLT49rASUHKcZNkog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QhUS5+y2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8C5606A31A;
	Mon, 21 Dec 2026 16:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QhUS5+y2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AA881F000D9;
	Mon, 21 Dec 2026 16:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869309;
	bh=gfoztyizwC6Ji/YRreFyMg35xoDcfLI35AASr6lmPeI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QhUS5+y2dCHQ3CzC7W3O4g/ErSUiOJc48w18GtPzgbbMVxO/UCKLtTnPpYroA4vRs
	 mGJ3tRzujbfWJKb9SHf+CKwI34lTcHchq5zbJDXzra9qZBleypNYw4ndEQkbgEkEed
	 7risMLL3VbN87RQwo4XVAhf6zMKMZPy2IS2UYrAI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Seth Langer <langerseth15@gmail.com>,
	Nathan Chancellor <nathan@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 344/359] kconfig: merge_config.sh: preserve mismatch warnings with -r
Date: Mon, 21 Dec 2026 16:54:04 +0100
Message-ID: <20261221155114.010143757@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Seth Langer <langerseth15@gmail.com>

[ Upstream commit 45906a16c1b14b9fbddcdf6f754d58830c1f35cf ]

The -r option enables reporting of redundant configuration entries.
However, the AWK-based configuration verification introduced an early
return in warn_mismatch() when this option is enabled, suppressing
warnings about requested configuration values that did not take effect.

When -r and -s are used together, the script still exits with an error
but fails to identify the configuration symbols responsible.

Remove the early return and the unused warnoverride/warnredun arguments
from the second AWK invocation, restoring mismatch diagnostics
independently of redundant entry reporting.

ChatGPT assisted in identifying the regression. Codex assisted
with implementation and automated regression testing.

Fixes: dfc97e1c5da5 ("scripts: kconfig: merge_config.sh: use awk in checks too")
Signed-off-by: Seth Langer <langerseth15@gmail.com>
[nathan: Adjust commit message and remove warnoverride argument from
         second awk invocation, as it is unused even indfc97e1c5da5]
Link: https://patch.msgid.link/20261217204752.52581-1-langerseth15@gmail.com
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 scripts/kconfig/merge_config.sh | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/scripts/kconfig/merge_config.sh b/scripts/kconfig/merge_config.sh
index ec242e03f509f..71c85cd5f19e1 100755
--- a/scripts/kconfig/merge_config.sh
+++ b/scripts/kconfig/merge_config.sh
@@ -295,9 +295,7 @@ make KCONFIG_ALLCONFIG=$TMP_FILE $OUTPUT_ARG $ALLTARGET
 
 # Check all specified config values took effect (might have missed-dependency issues)
 if ! "$AWK" -v prefix="$CONFIG_PREFIX" \
-	-v warnoverride="$WARNOVERRIDE" \
-	-v strict="$STRICT" \
-	-v warnredun="$WARNREDUN" '
+	-v strict="$STRICT" '
 BEGIN {
 	strict_violated = 0
 	cfg_regex = "^" prefix "[a-zA-Z0-9_]+"
@@ -318,7 +316,6 @@ function get_cfg(line) {
 }
 
 function warn_mismatch(cfg, merged, final) {
-	if (warnredun == "true") return
 	if (final == "" && !(merged ~ / is not set$/ || merged ~ /=n$/)) {
 		print "WARNING: Value requested for " cfg " not in final .config"
 		print "Requested value: " merged
-- 
2.53.0



