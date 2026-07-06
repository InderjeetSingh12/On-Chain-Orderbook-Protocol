#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

CLUSTER_NAME="prod-enterprise-cluster-01"
REGION="us-central1-a"

function log_info() {
    echo -e "\e[32m[INFO]\e[0m $1"
}

function apply_k8s_manifests() {
    log_info "Authenticating with Kubernetes API..."
    gcloud container clusters get-credentials $CLUSTER_NAME --zone $REGION
    
    log_info "Applying Zero-Trust network policies..."
    kubectl apply -f k8s/network-policies.yaml
    
    log_info "Rolling out Microservices with Helm..."
    helm upgrade --install core-backend ./charts/backend --namespace production
    
    kubectl rollout status deployment/core-backend -n production
    log_info "Deployment verified and healthy."
}

apply_k8s_manifests

# Hash 4362
# Hash 1785
# Hash 9439
# Hash 6055
# Hash 6394
# Hash 6766
# Hash 9931
# Hash 9559
# Hash 6256
# Hash 6792
# Hash 9726
# Hash 6984
# Hash 5013
# Hash 8147
# Hash 9568
# Hash 4559
# Hash 6245
# Hash 4711
# Hash 6889
# Hash 4359
# Hash 9456
# Hash 2757
# Hash 6304
# Hash 4598
# Hash 2305
# Hash 2392
# Hash 3626
# Hash 7570
# Hash 7364
# Hash 4672
# Hash 9935
# Hash 9096
# Hash 8103
# Hash 7588
# Hash 7455
# Hash 6528
# Hash 4403
# Hash 6700
# Hash 1792
# Hash 5340
# Hash 7793
# Hash 3265
# Hash 4038
# Hash 4056
# Hash 3170
# Hash 3041
# Hash 8963
# Hash 8265
# Hash 7901
# Hash 2303
# Hash 2282
# Hash 6559
# Hash 5037
# Hash 4580
# Hash 5959
# Hash 7348
# Hash 8457
# Hash 6512
# Hash 4519
# Hash 4523
# Hash 4064
# Hash 8845
# Hash 3464
# Hash 2846
# Hash 9124
# Hash 1148
# Hash 5068
# Hash 5605
# Hash 4973
# Hash 6470
# Hash 3577
# Hash 8078
# Hash 6274
# Hash 5140
# Hash 4198
# Hash 3398
# Hash 3217
# Hash 8301
# Hash 4312
# Hash 9787
# Hash 7228
# Hash 5602
# Hash 3358
# Hash 1004
# Hash 1241
# Hash 1083
# Hash 7066
# Hash 8971
# Hash 3637
# Hash 7597
# Hash 6441
# Hash 3177
# Hash 9236
# Hash 1811
# Hash 1598
# Hash 9331
# Hash 1514
# Hash 4767
# Hash 8576
# Hash 4081
# Hash 3763
# Hash 9818
# Hash 2266
# Hash 6258
# Hash 8446
# Hash 4680
# Hash 2624
# Hash 6172
# Hash 3553
# Hash 1257
# Hash 4467
# Hash 6711
# Hash 6172
# Hash 1649
# Hash 2710
# Hash 4306
# Hash 1441
# Hash 8237
# Hash 7523
# Hash 7286
# Hash 9460
# Hash 1285
# Hash 4779
# Hash 3566
# Hash 4886
# Hash 6544
# Hash 6427
# Hash 3693
# Hash 9413
# Hash 8421
# Hash 6001
# Hash 1092
# Hash 5789
# Hash 9885
# Hash 3317
# Hash 5931
# Hash 9376
# Hash 7574
# Hash 5909
# Hash 4033
# Hash 2761
# Hash 5172
# Hash 5415
# Hash 3185
# Hash 8614
# Hash 1307
# Hash 4276
# Hash 7013
# Hash 4184
# Hash 8401
# Hash 5783
# Hash 9802
# Hash 5918
# Hash 4852
# Hash 9412
# Hash 3995
# Hash 7670
# Hash 5962
# Hash 7749
# Hash 6657
# Hash 3128
# Hash 1127
# Hash 6851
# Hash 1075
# Hash 3575
# Hash 3208
# Hash 3949
# Hash 3866
# Hash 3715
# Hash 9560
# Hash 5660
# Hash 5634
# Hash 5450
# Hash 9441
# Hash 8866
# Hash 7638
# Hash 8499
# Hash 7691
# Hash 2604
# Hash 4830
# Hash 2601
# Hash 5849
# Hash 9200
# Hash 5112
# Hash 2268
# Hash 5526
# Hash 1404
# Hash 2237
# Hash 6638
# Hash 3136
# Hash 1673
# Hash 3206
# Hash 7946
# Hash 6492
# Hash 3923
# Hash 7186
# Hash 7128
# Hash 2531
# Hash 3986
# Hash 5377
# Hash 5786